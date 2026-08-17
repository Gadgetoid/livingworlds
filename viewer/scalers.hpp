// Pixel-art upscalers, carried over from the SEIZE4DosBox viewer.
//
// These are the standard family -- Scale2x/3x, Eagle, the SaI pair and xBR --
// operating on packed 0xAARRGGBB. They matter here because the art is dithered
// everywhere for its gradients, and a nearest-neighbour upscale magnifies the
// dither along with everything else. The interpolating ones (the SaI family and
// xBR) blend it; the edge-preserving ones (Scale2x, Eagle) keep it, which is
// sometimes what you want.
#pragma once

#include <cstdint>

namespace lw {

using ScaleFn = void (*)(const std::uint32_t* src, int srcW, int srcH,
                         std::uint32_t* dst, int dstPitch);

struct Scaler {
    const char* name;
    int factor;
    ScaleFn fn;
};

extern const Scaler kScalers[];
extern const int kScalerCount;

}  // namespace lw
