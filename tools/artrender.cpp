// Renders a scene to raw rgb24 on stdout.
//   artrender <art> <month> lapse <secsPerFrame> <samplesPerFrame>
//   artrender <art> <month> clip  <startSec> <frames> [enginePerFrame] [samples]
//
// lapse compresses a whole month; clip runs from a given moment at a whole
// number of engine frames per output frame. Neither takes a cycling rate, and
// neither slows the cycling to suit itself: a band offset is a function of the
// frame number, so anything else desynchronises the palette from the effects
// that live by an offset. A compressed clip aliases the cycling because a real
// one would, and `samples` turns that into an exposure rather than a flicker.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 4) {
        std::fprintf(stderr, "usage: artrender <art> <month> lapse|clip ...\n");
        return 2;
    }
    const int month = std::atoi(argv[2]);
    const bool clip = std::strcmp(argv[3], "clip") == 0;

    lw::cFile f;
    f.Init();
    f.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { f.Open(); art.Open(&f); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    lw::Scene scene;
    if (!scene.Load(art, month)) { std::fprintf(stderr, "month %d failed\n", month); return 1; }
    const int w = scene.Width(), h = scene.Height();
    std::vector<std::uint8_t> rgb(static_cast<std::size_t>(w) * h * 3);

    std::fprintf(stderr,
                 "month %2d: %dx%d, %zu palette keys, %zu band lives, %zu placed overlays\n",
                 month, w, h, scene.PaletteKeyCount(),
                 scene.Cycling().Lives().size(), scene.OverlayCount());

    if (!clip) {
        const std::uint32_t step = argc > 4 ? std::strtoul(argv[4], nullptr, 10) : 300;
        const int samples = argc > 5 ? std::atoi(argv[5]) : 12;
        const std::uint32_t frames = scene.Span() / step + 1;
        std::fprintf(stderr,
                     "  lapse: %u frames at %us, %d samples/frame -> %.1fs at 60fps (%ux)\n",
                     frames, step, samples, frames / 60.0, step * 60);
        for (std::uint32_t i = 0; i < frames; ++i) {
            scene.RenderAveraged(i * step, step, samples, rgb.data());
            if (fwrite(rgb.data(), 1, rgb.size(), stdout) != rgb.size()) return 1;
        }
    } else {
        // Output frames land on engine frames: the step is a whole multiple of
        // 62ms, so the cycling bands, which advance once per accepted frame,
        // are at a phase the engine actually passed through rather than one
        // interpolated between two. A step of 1 is every engine frame; larger
        // steps drop frames rather than resampling, because the moments the
        // almanac names run for half an hour and a clip that shows all of one
        // at 1x is four hundred seconds of video.
        const std::uint32_t start = argc > 4 ? std::strtoul(argv[4], nullptr, 10) : 0;
        // The length is a frame count, not a duration. Seconds cannot express
        // it: a scene that comes back to its opening frame after 330 engine
        // frames is 20.46s long, and rounding that to 20 leaves the clip eight
        // frames short of the seam, which is the difference between a seamless
        // loop and an obvious cut.
        const std::uint32_t frames = argc > 5 ? std::strtoul(argv[5], nullptr, 10) : 484;
        const std::uint32_t step = argc > 6 ? std::strtoul(argv[6], nullptr, 10) : 1;
        const int samples = argc > 7 ? std::atoi(argv[7]) : 1;
        const std::uint64_t ms = static_cast<std::uint64_t>(lw::Scene::kFrameMs) * step;
        std::fprintf(stderr,
                     "  clip: t=%u for %llums of scene time, %u frames of %u "
                     "engine frames (%llums), %ux, %d samples/frame, %d "
                     "overlays live at start\n",
                     start, static_cast<unsigned long long>(frames * ms), frames,
                     step, static_cast<unsigned long long>(ms), step, samples,
                     scene.ActiveAt(start));
        scene.DumpNear(start, 30);
        // A clip is a scene opened at `start`, which is cMonth::SeekTo: the
        // cycling list is reloaded with every band at offset zero, so the
        // cCycOver family is timed from here and not from the 1st.
        scene.SeekTo(start);
        for (std::uint32_t i = 0; i < frames; ++i) {
            scene.RenderAveragedMs(static_cast<std::uint64_t>(start) * 1000 + i * ms,
                                   ms, samples, rgb.data());
            if (fwrite(rgb.data(), 1, rgb.size(), stdout) != rgb.size()) return 1;
        }
    }
    return 0;
}
