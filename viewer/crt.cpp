#include "crt.hpp"

#include <algorithm>
#include <functional>
#include <cmath>
#include <thread>
#include <vector>

namespace lw {
namespace {

// The beam spot, as a fraction of one original pixel. Small on purpose: the
// point is to take the hard edge off the upscale, not to blur the image back
// into the mush that made anyone want a pixel-art scaler in the first place.
constexpr float kBeamSigma = 0.30f;

constexpr float kBloom = 0.5f;
constexpr float kBloomSigma = 2.0f;      // in original pixels
constexpr int kBloomRadius = 5;

// Where the bloom starts, as a multiple of the frame's own mean luminance, and
// the ceiling on that. See the note in CrtApply.
constexpr float kBloomKnee = 0.9f;
constexpr float kBloomKneeMax = 0.85f;

// Both directions of the sRGB curve, tabulated. Encode used to be three
// std::pow calls per pixel, which at these sizes is millions a frame.
constexpr int kEncodeSteps = 4096;

inline float Clamp01(float v) { return v < 0.0f ? 0.0f : (v > 1.0f ? 1.0f : v); }

struct Curve {
    float decode[256];
    std::uint8_t encode[kEncodeSteps + 1];

    Curve() {
        for (int i = 0; i < 256; ++i) {
            const float f = i / 255.0f;
            decode[i] = f <= 0.04045f ? f / 12.92f
                                      : std::pow((f + 0.055f) / 1.055f, 2.4f);
        }
        for (int i = 0; i <= kEncodeSteps; ++i) {
            const float v = static_cast<float>(i) / kEncodeSteps;
            const float f = v <= 0.0031308f
                                ? v * 12.92f
                                : 1.055f * std::pow(v, 1.0f / 2.4f) - 0.055f;
            encode[i] = static_cast<std::uint8_t>(Clamp01(f) * 255.0f + 0.5f);
        }
    }
};

const Curve& Srgb() {
    static const Curve c;
    return c;
}

inline std::uint8_t Encode(float v) {
    return Srgb().encode[static_cast<int>(Clamp01(v) * kEncodeSteps + 0.5f)];
}

// A separable Gaussian, not the box blur this file used to run: a box kernel is
// square, so every highlight bloomed into a rectangle.
std::vector<float> Kernel(float sigma, int radius) {
    std::vector<float> k(static_cast<std::size_t>(radius) + 1);
    float sum = 0.0f;
    for (int i = 0; i <= radius; ++i) {
        k[i] = std::exp(-(i * i) / (2.0f * sigma * sigma));
        sum += i ? 2 * k[i] : k[i];
    }
    for (float& v : k) v /= sum;
    return k;
}

// Split across cores by output row, and with the clamped edges peeled off so
// the middle of each row has no bounds check in it. This is the whole cost of
// the filter -- at 4x it is a few million pixels through two separable passes
// twice over -- so it is worth the shape.
void ForEachBand(int rows, const std::function<void(int, int)>& fn) {
    unsigned cores = std::thread::hardware_concurrency();
    if (cores < 1) cores = 1;
    if (cores > 8) cores = 8;
    if (cores == 1 || rows < 64) { fn(0, rows); return; }
    std::vector<std::thread> pool;
    const int step = (rows + static_cast<int>(cores) - 1) / static_cast<int>(cores);
    for (int y = 0; y < rows; y += step)
        pool.emplace_back(fn, y, std::min(y + step, rows));
    for (std::thread& t : pool) t.join();
}

void BlurPlanes(std::vector<float>& buf, int w, int h, const std::vector<float>& k) {
    const int r = static_cast<int>(k.size()) - 1;
    if (r <= 0 || w <= 0 || h <= 0) return;
    std::vector<float> tmp(buf.size());
    const float* kern = k.data();

    ForEachBand(h, [&](int y0, int y1) {
        for (int y = y0; y < y1; ++y) {
            const float* row = &buf[static_cast<std::size_t>(y) * w * 3];
            float* dst = &tmp[static_cast<std::size_t>(y) * w * 3];
            for (int x = 0; x < w; ++x) {
                const bool edge = x < r || x + r >= w;
                for (int c = 0; c < 3; ++c) {
                    float sum = row[x * 3 + c] * kern[0];
                    if (edge) {
                        for (int i = 1; i <= r; ++i) {
                            const int a = x - i < 0 ? 0 : x - i;
                            const int b = x + i >= w ? w - 1 : x + i;
                            sum += (row[a * 3 + c] + row[b * 3 + c]) * kern[i];
                        }
                    } else {
                        for (int i = 1; i <= r; ++i)
                            sum += (row[(x - i) * 3 + c] + row[(x + i) * 3 + c]) * kern[i];
                    }
                    dst[x * 3 + c] = sum;
                }
            }
        }
    });

    ForEachBand(h, [&](int y0, int y1) {
        for (int y = y0; y < y1; ++y) {
            const bool edge = y < r || y + r >= h;
            float* dst = &buf[static_cast<std::size_t>(y) * w * 3];
            const std::size_t stride = static_cast<std::size_t>(w) * 3;
            const float* mid = &tmp[static_cast<std::size_t>(y) * stride];
            for (int x = 0; x < w; ++x)
                for (int c = 0; c < 3; ++c) {
                    float sum = mid[x * 3 + c] * kern[0];
                    for (int i = 1; i <= r; ++i) {
                        const int a = edge ? (y - i < 0 ? 0 : y - i) : y - i;
                        const int b = edge ? (y + i >= h ? h - 1 : y + i) : y + i;
                        sum += (tmp[static_cast<std::size_t>(a) * stride + x * 3 + c] +
                                tmp[static_cast<std::size_t>(b) * stride + x * 3 + c]) *
                               kern[i];
                    }
                    dst[x * 3 + c] = sum;
                }
        }
    });
}

}  // namespace

void CrtApply(std::uint32_t* pixels, int w, int h, int upscale,
              const CrtSettings&) {
    if (w <= 0 || h <= 0) return;
    if (upscale < 1) upscale = 1;
    const Curve& srgb = Srgb();
    const std::size_t n = static_cast<std::size_t>(w) * h;

    // Channel order is the texture's: ABGR8888, so red is the low byte. It
    // matters here and not in the scalers, because the luminance weights below
    // are not symmetric.
    std::vector<float> lin(n * 3);
    for (std::size_t i = 0; i < n; ++i) {
        const std::uint32_t p = pixels[i];
        lin[i * 3] = srgb.decode[p & 0xFF];
        lin[i * 3 + 1] = srgb.decode[(p >> 8) & 0xFF];
        lin[i * 3 + 2] = srgb.decode[(p >> 16) & 0xFF];
    }

    // Where the highlights start is a property of the frame, not a constant.
    // Blooming everything above a fixed level is right at night and wrong by
    // day: measured over this art, mean linear luminance runs about 0.002 at 2am
    // and 0.10 to 0.39 at midday, a factor of a hundred and more. A fixed
    // threshold that picks a lamp out of the dark picks out half a daylit scene,
    // and since the bloom is a blur of everything above it, the whole frame
    // lifts and goes milky.
    //
    // So the knee tracks the frame's own mean, and the highlight term is
    // renormalised above it so the brightest things still bloom at full strength
    // rather than being scaled down along with the midtones. It is eye
    // adaptation without the lag. The multiplier is deliberately gentle: a
    // daylit snow scene genuinely does look better for the bloom softening it,
    // and a knee aggressive enough to flatten midday flattens that too.
    float meanLuma = 0.0f;
    for (std::size_t i = 0; i < n; ++i)
        meanLuma += 0.2126f * lin[i * 3] + 0.7152f * lin[i * 3 + 1] +
                    0.0722f * lin[i * 3 + 2];
    meanLuma /= static_cast<float>(n);
    const float knee = std::min(meanLuma * kBloomKnee, kBloomKneeMax);
    const float kneeScale = 1.0f / (1.0f - knee);

    // Bloom at original-pixel resolution rather than at the upscaled one. The
    // radius is measured in original pixels, so at 4x a full-resolution blur
    // would be a 41-tap kernel over sixteen times the pixels for a result that
    // is smooth by construction. Downsample, blur, add back bilinearly.
    {
        const int bw = std::max(1, w / upscale), bh = std::max(1, h / upscale);
        std::vector<float> small(static_cast<std::size_t>(bw) * bh * 3, 0.0f);
        for (int y = 0; y < bh; ++y)
            for (int x = 0; x < bw; ++x) {
                float acc[3] = {0.0f, 0.0f, 0.0f};
                int count = 0;
                for (int dy = 0; dy < upscale; ++dy)
                    for (int dx = 0; dx < upscale; ++dx) {
                        const int sx = x * upscale + dx, sy = y * upscale + dy;
                        if (sx >= w || sy >= h) continue;
                        const std::size_t o = (static_cast<std::size_t>(sy) * w + sx) * 3;
                        for (int c = 0; c < 3; ++c) acc[c] += lin[o + c];
                        ++count;
                    }
                const std::size_t d = (static_cast<std::size_t>(y) * bw + x) * 3;
                for (int c = 0; c < 3; ++c) {
                    const float v = count ? acc[c] / count : 0.0f;
                    // Squared, so dark detail keeps its edges and only the
                    // bright end spreads, which is how phosphor behaves.
                    const float hi = v > knee ? (v - knee) * kneeScale : 0.0f;
                    small[d + c] = hi * hi;
                }
            }
        BlurPlanes(small, bw, bh, Kernel(kBloomSigma, kBloomRadius));
        for (int y = 0; y < h; ++y) {
            const float fy = std::min(static_cast<float>(y) / upscale, bh - 1.0f);
            const int y0 = static_cast<int>(fy), y1 = std::min(y0 + 1, bh - 1);
            const float ty = fy - y0;
            for (int x = 0; x < w; ++x) {
                const float fx = std::min(static_cast<float>(x) / upscale, bw - 1.0f);
                const int x0 = static_cast<int>(fx), x1 = std::min(x0 + 1, bw - 1);
                const float tx = fx - x0;
                const std::size_t a = (static_cast<std::size_t>(y0) * bw + x0) * 3;
                const std::size_t b = (static_cast<std::size_t>(y0) * bw + x1) * 3;
                const std::size_t c0 = (static_cast<std::size_t>(y1) * bw + x0) * 3;
                const std::size_t d = (static_cast<std::size_t>(y1) * bw + x1) * 3;
                const std::size_t o = (static_cast<std::size_t>(y) * w + x) * 3;
                for (int k = 0; k < 3; ++k) {
                    const float top = small[a + k] * (1 - tx) + small[b + k] * tx;
                    const float bot = small[c0 + k] * (1 - tx) + small[d + k] * tx;
                    lin[o + k] += (top * (1 - ty) + bot * ty) * kBloom;
                }
            }
        }
    }

    // The beam spot, at the resolution the image is actually shown at. Sized
    // from the upscale so it stays the same fraction of an original pixel: the
    // hard edge goes, the block does not.
    const float sigma = kBeamSigma * upscale;
    const int radius = std::max(1, static_cast<int>(std::ceil(sigma * 2.5f)));
    BlurPlanes(lin, w, h, Kernel(sigma, radius));

    ForEachBand(h, [&](int y0, int y1) {
        for (std::size_t i = static_cast<std::size_t>(y0) * w;
             i < static_cast<std::size_t>(y1) * w; ++i)
            pixels[i] = 0xFF000000u |
                        (static_cast<std::uint32_t>(Encode(lin[i * 3 + 2])) << 16) |
                        (static_cast<std::uint32_t>(Encode(lin[i * 3 + 1])) << 8) |
                        static_cast<std::uint32_t>(Encode(lin[i * 3]));
    });
}

}  // namespace lw
