// The display filter: a subtle beam softening and a highlight bloom, both in
// linear light. Everything else that was here has gone, for reasons worth
// keeping:
//
//   barrel distortion and corner vignetting model the geometry of a whole tube,
//   and this was a windowed screensaver, so they had nothing to act on;
//
//   the aperture grille and the scanline profile assume the output grid is the
//   display's, and here it is whatever the upscaler has left it as, so the
//   stripes land at an arbitrary pitch and read as an artefact rather than as
//   glass;
//
//   gamma and brightness existed to pay back what the grille and scanlines took,
//   and with those gone there is nothing to pay back.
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
