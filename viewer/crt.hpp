// The display filter: a beam softening and a highlight bloom, both in linear
// light. The rest of the usual CRT kit is absent, and each has a reason:
//
//   barrel distortion and corner vignetting model tube geometry. The original
//   ran in a window, so there is no tube for them to act on.
//
//   the aperture grille and the scanline profile need the output grid to be the
//   display's. Here it is whatever the upscaler left, at an arbitrary pitch, so
//   the stripes read as an artefact instead of as glass.
//
//   gamma and brightness paid back what the grille and scanlines took. With
//   those two gone there is nothing owed.
//
// It runs in place on packed 0xAARRGGBB **after** the upscaler, not before. The
// pixel-art scalers compare pixels for exact equality, so anything that softens
// the image first defeats them completely.
//
// `upscale` is the scaler's factor. Both kernels are sized from it so the
// softening stays a fixed fraction of an original pixel however far the image
// has been magnified: enough to take the edge off, not enough to stop it reading
// as pixels.
#pragma once

#include <cstdint>

namespace lw {

struct CrtSettings {
    bool on = true;
};

void CrtApply(std::uint32_t* pixels, int w, int h, int upscale,
              const CrtSettings& s);

}  // namespace lw
