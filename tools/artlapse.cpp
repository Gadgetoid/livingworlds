// Renders a month as a timelapse with the overlay layer off, writing rgb24
// frames to stdout.
//
// This is the palette check: base bitmap, section 3 timeline, section 7 cycling
// schedule, nothing inferred on top. artrender does the same thing with the
// overlays drawn and the frames averaged.
//
// The cycling rate is a caller decision. The original advanced its bands once
// per engine update with no time scaling, so at a timelapse ratio of thousands
// to one there is no faithful answer: running them at true speed is aliasing,
// not animation. They are stepped a fixed number of times per output frame and
// the ratio is printed, so what is shown is stated rather than implied.
#include <cstdio>
#include <cstdlib>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 3) {
        std::fprintf(stderr,
                     "usage: artlapse <file.art> <month> [secsPerFrame]\n");
        return 2;
    }
    const int month = std::atoi(argv[2]);
    const std::uint32_t step = argc > 3 ? std::strtoul(argv[3], nullptr, 10) : 300;

    lw::cFile file;
    file.Init();
    file.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { file.Open(); art.Open(&file); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    lw::Scene scene;
    if (!scene.Load(art, month)) { std::fprintf(stderr, "month %d missing\n", month); return 1; }
    scene.SetOverlays(false);

    const int w = scene.Width(), h = scene.Height();
    const std::uint32_t span = scene.Span();
    const std::uint32_t frames = span / step + 1;
    std::fprintf(stderr,
                 "month %2d: %dx%d, %zu palette keys over %.1f days, "
                 "%zu cycle events\n"
                 "  %u frames at %u s/frame -> %.1f s of video at 60fps (%ux speed)\n",
                 month, w, h, scene.PaletteKeyCount(), span / 86400.0,
                 scene.CycleEventCount(), frames, step, frames / 60.0, step * 60);

    std::vector<std::uint8_t> rgb(static_cast<std::size_t>(w) * h * 3);
    for (std::uint32_t f = 0; f < frames; ++f) {
        scene.RenderSecond(f * step, rgb.data());
        if (fwrite(rgb.data(), 1, rgb.size(), stdout) != rgb.size()) return 1;
    }
    return 0;
}
