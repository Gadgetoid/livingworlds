// Checks every moment the almanac names against what the scene actually draws.
//
// Section 9 is the file's own claim about itself: "March 31, 2:50am - 3:20am /
// Approaching Line Storm". tools/almanac.py parses those into a TSV of
// month, start, end, title, and this walks each one at the engine's own frame
// rate and reports which event kinds were composed. A moment that draws nothing
// is either an effect that is not reaching the screen or a reading that is
// wrong, and either way it is a defect the rest of the tooling will not show.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <map>
#include <string>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

namespace {

struct Moment {
    int month = 0;
    std::uint32_t start = 0;
    std::uint32_t end = 0;          // 0 when the almanac names a single instant
    std::string title;
};

// The window to look in. A named instant is the moment the almanac points at,
// and the effects around it run for seconds to minutes, so a few minutes either
// side is what a viewer told to look then would see.
constexpr std::uint32_t kPad = 180;

}  // namespace

int main(int argc, char** argv) {
    if (argc < 3) {
        std::fprintf(stderr, "usage: artalmanac <art> <moments.tsv>\n");
        return 2;
    }
    std::vector<Moment> moments;
    {
        std::FILE* f = std::fopen(argv[2], "r");
        if (!f) { std::fprintf(stderr, "cannot open %s\n", argv[2]); return 1; }
        char line[512];
        while (std::fgets(line, sizeof line, f)) {
            Moment m;
            char endTok[64] = {0}, title[256] = {0};
            if (std::sscanf(line, "%d\t%u\t%63[^\t]\t%255[^\n]", &m.month, &m.start,
                            endTok, title) != 4)
                continue;
            m.end = endTok[0] == '-' ? 0 : std::strtoul(endTok, nullptr, 10);
            m.title = title;
            moments.push_back(m);
        }
        std::fclose(f);
    }

    lw::cFile file;
    file.Init();
    file.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { file.Open(); art.Open(&file); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    int empty = 0;
    int loaded = 0;
    lw::Scene scene;
    for (std::size_t i = 0; i < moments.size(); ++i) {
        const Moment& m = moments[i];
        if (m.month != loaded) {
            lw::Scene fresh;
            if (!fresh.Load(art, m.month)) {
                std::printf("month %d failed to load\n", m.month);
                return 1;
            }
            scene = std::move(fresh);
            loaded = m.month;
        }
        std::vector<std::uint8_t> rgb(
            static_cast<std::size_t>(scene.Width()) * scene.Height() * 3);

        const std::uint32_t from = m.start > kPad ? m.start - kPad : 0;
        const std::uint32_t to = (m.end ? m.end : m.start) + kPad;
        // A named moment is a scene opened at that moment, which is
        // cMonth::SeekTo: the cycling list is reloaded with every band at
        // offset zero, so the effects that live by a band offset are timed
        // from here.
        scene.SeekTo(from);
        std::map<std::uint16_t, int> kinds;
        int frames = 0;
        for (std::uint64_t ms = from * 1000ull; ms < to * 1000ull;
             ms += lw::Scene::kFrameMs) {
            scene.Render(ms, rgb.data());
            ++frames;
            for (std::size_t k : scene.Drawn())
                ++kinds[scene.Overlays()[k].kind];
        }
        std::printf("%2d %-38s t=%-8u %5d frames", m.month, m.title.c_str(),
                    m.start, frames);
        if (kinds.empty()) {
            std::printf("   NOTHING DRAWN\n");
            ++empty;
            continue;
        }
        for (const auto& [kind, n] : kinds)
            std::printf("  k%u:%d", kind, n);
        std::printf("\n");
    }
    std::printf("\n%zu moments, %d drew nothing\n", moments.size(), empty);
    return empty ? 1 : 0;
}
