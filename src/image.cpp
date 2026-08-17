#include "lw/image.hpp"

#include <cstring>

namespace lw {

std::vector<std::uint8_t> RleDecode(const std::uint8_t* src, std::size_t srcLen,
                                    std::size_t outLen) {
    std::vector<std::uint8_t> out;
    out.reserve(outLen);
    std::size_t i = 0;
    while (out.size() < outLen && i < srcLen) {
        const std::int8_t c = static_cast<std::int8_t>(src[i++]);
        if (c < 0) {
            if (i >= srcLen) break;
            const std::size_t count = static_cast<std::size_t>(2 - c);
            const std::uint8_t v = src[i++];
            for (std::size_t k = 0; k < count && out.size() < outLen; ++k) out.push_back(v);
        } else {
            const std::size_t count = static_cast<std::size_t>(c) + 1;
            for (std::size_t k = 0; k < count; ++k) {
                if (i >= srcLen) break;
                if (out.size() < outLen) out.push_back(src[i]);
                ++i;
            }
        }
    }
    return out;
}

void cImage::Init() {
    bounds_.Init();
    header_ = BitmapHeader{};
    pixels_.clear();
    f08_ = 0;
    f0F_ = 0;
    state_ = 0;
}

void cImage::Construct() { bounds_.Init(); }

bool cImage::LoadRecord(const std::uint8_t* data, std::size_t size) {
    if (size < 8) return false;
    auto rd = [data](std::size_t o) {
        return static_cast<std::uint16_t>(data[o] | (data[o + 1] << 8));
    };
    header_.reserved = rd(0);
    header_.format = rd(2);
    header_.width = rd(4);
    header_.height = rd(6);
    if (!header_.width || !header_.height) return false;

    const std::size_t need = header_.PixelBytes();
    pixels_ = RleDecode(data + 8, size - 8, need);
    bounds_ = cRect(0, 0, static_cast<std::int16_t>(header_.width),
                    static_cast<std::int16_t>(header_.height));
    state_ = header_.Depth() == 8 ? 3 : 1;   // seg3:0960 / seg3:0A37
    return pixels_.size() == need;
}

// `atX`/`atY` and the destination are in destination pixels, so at scale > 1
// they carry the sub-pixel part of the position and each source pixel becomes a
// scale by scale block. The stencil stays at scene resolution and is sampled
// back down, because it is the month's own 1bpp bitmap and there is nothing
// finer to ask it.
void cImage::DrawOnto(std::uint8_t* dst, int dstW, int dstH, int atX, int atY,
                      const cImage* sky, int scale) const {
    if (scale < 1) scale = 1;
    for (int y = 0; y < header_.height; ++y)
        for (int x = 0; x < header_.width; ++x) {
            const std::uint8_t v = PixelAt(x, y);
            if (v == 0) continue;                    // BuildMask's PALETTEINDEX(0)
            const int bx = atX + x * scale, by = atY + y * scale;
            for (int sy = 0; sy < scale; ++sy) {
                const int dy = by + sy;
                if (dy < 0 || dy >= dstH) continue;
                for (int sx = 0; sx < scale; ++sx) {
                    const int dx = bx + sx;
                    if (dx < 0 || dx >= dstW) continue;
                    if (sky && sky->PixelAt(dx / scale, dy / scale)) continue;
                    dst[static_cast<std::size_t>(dy) * dstW + dx] = v;
                }
            }
        }
}

std::uint8_t cImage::PixelAt(int x, int y) const {
    if (x < 0 || y < 0 || x >= header_.width || y >= header_.height) return 0;
    const std::size_t stride = header_.Stride();
    if (header_.Depth() == 1) {
        const std::uint8_t byte = pixels_[y * stride + (x >> 3)];
        return static_cast<std::uint8_t>((byte >> (7 - (x & 7))) & 1);
    }
    return pixels_[y * stride + x];
}

}  // namespace lw
