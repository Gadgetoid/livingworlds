// Coverage: does every event kind in every month actually reach the screen?
//
// The almanac fixture checks the moments the file advertises. This checks the
// rest: for each kind a month's section 6 carries, it samples a few events and
// walks a window around each at the engine's frame rate. A kind that never
// composes anywhere is an effect the port is dropping, which is the defect that
// has cost this project the most passes and the one nothing else catches.
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/event.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 2) { std::fprintf(stderr, "usage: artcover <art>\n"); return 2; }
    lw::cFile file;
    file.Init();
    file.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { file.Open(); art.Open(&file); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    const int kSamples = 3;
    const std::uint32_t kWindow = 60;
    const std::uint32_t kLead = 2;
    int missing = 0;

    for (int month = 1; month <= 12; ++month) {
        lw::Scene scene;
        if (!scene.Load(art, month)) continue;
        std::vector<std::uint8_t> rgb(
            static_cast<std::size_t>(scene.Width()) * scene.Height() * 3);

        // Sample fire times per kind from what the scene actually placed, so a
        // kind dropped at load shows up as placed-zero rather than never-drawn.
        std::map<std::uint16_t, std::vector<std::uint32_t>> fires;
        for (const auto& o : scene.Overlays())
            if (fires[o.kind].size() < kSamples) fires[o.kind].push_back(o.fire);

        const auto* rec = art.Find(6, static_cast<std::uint16_t>(month * 1000));
        std::set<std::uint16_t> authored;
        if (rec) {
            const auto b = art.Load(*rec);
            for (const auto& e : lw::ParseEvents(b.data(), b.size()))
                if (e.arg >= 0) authored.insert(e.kind);
        }

        std::printf("month %2d:", month);
        for (std::uint16_t kind : authored) {
            // cMoon is drawn from Scene's own moon list rather than from the
            // overlay vector, so kinds 37 and 38 have no overlay to look for.
            if ((kind == 37 || kind == 38) && scene.MoonCount()) continue;
            auto it = fires.find(kind);
            if (it == fires.end()) {
                std::printf("  k%u:UNPLACED", kind);
                ++missing;
                continue;
            }
            int hits = 0;
            for (std::uint32_t fire : it->second) {
                // Reaching an event means running the clock onto it, so seek
                // just short of the fire and let the walk arrive: seeking onto
                // it exactly is cMonth::SeekTo, which does not re-spawn an
                // instantaneous event.
                scene.SeekTo(fire > kLead ? fire - kLead : 0);
                for (std::uint64_t ms = (fire > kLead ? fire - kLead : 0) * 1000ull;
                     ms < (fire + kWindow) * 1000ull && !hits;
                     ms += lw::Scene::kFrameMs) {
                    scene.Render(ms, rgb.data());
                    for (std::size_t k : scene.Drawn())
                        if (scene.Overlays()[k].kind == kind) { ++hits; break; }
                }
                if (hits) break;
            }
            if (!hits) { std::printf("  k%u:NEVER", kind); ++missing; }
        }
        std::printf("  ok\n");
    }
    std::printf("\n%d kinds unplaced or never drawn\n", missing);
    return missing ? 1 : 0;
}
