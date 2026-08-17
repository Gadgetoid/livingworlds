// Reports what the palette path selects at a given time, so a claim about a
// colour can be checked without rendering anything.
//
//   artpal <file.art> <month> [index] [step]
//
// For each step through the day it prints the bracketing pair of section 3
// keys, the per-mille mix between them, the section 2 cycling set the section 7
// schedule has live, and the resulting colour at `index`.
#include <cstdio>
#include <cstdlib>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/error.hpp"
#include "lw/event.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 3) {
        std::fprintf(stderr, "usage: artpal <file.art> <month> [index] [step]\n");
        return 2;
    }
    const int month = std::atoi(argv[2]);
    const int index = argc > 3 ? std::atoi(argv[3]) : 160;
    const std::uint32_t step = argc > 4 ? std::strtoul(argv[4], nullptr, 10) : 3600;

    lw::cFile file;
    file.Init();
    file.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { file.Open(); art.Open(&file); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    const std::uint16_t id = static_cast<std::uint16_t>(month * 1000);
    const auto* trec = art.Find(3, id);
    if (!trec) { std::fprintf(stderr, "month %d has no section 3 record\n", month); return 1; }
    const auto tb = art.Load(*trec);
    const auto keys = lw::ParseColorKeys(tb.data(), tb.size());

    std::vector<lw::CycleEvent> events;
    if (const auto* crec = art.Find(7, id)) {
        const auto cb = art.Load(*crec);
        events = lw::ParseCycleEvents(cb.data(), cb.size());
    }

    auto palette = [&](std::uint16_t pid, lw::cColorTable& out) {
        const auto* r = art.Find(1, pid);
        out.Init();
        out.SetCount(lw::kPaletteSize);
        out.Allocate();
        if (!r) return false;
        const auto b = art.Load(*r);
        out.LoadRecord(b.data(), b.size());
        return true;
    };
    auto keyPalette = [&](const lw::ColorKey& k, lw::cColorTable& out) {
        if (!palette(k.palette, out)) return;
        if (!k.palette2) return;
        lw::cColorTable second;
        if (!palette(k.palette2, second)) return;
        for (int i = 0; i < lw::kPaletteSize; ++i)
            out[i] = lw::BlendEntry(out[i], second[i], k.mix);
    };

    std::printf("month %d: %zu keys, %zu cycle events, index %d\n",
                month, keys.size(), events.size(), index);
    for (std::uint32_t t = 0; t < 86400; t += step) {
        std::size_t prev = 0, next = 0;
        if (!lw::BracketColorKeys(keys, t, prev, next)) break;
        const int mix = lw::Progress(keys[prev].time, t, keys[next].time);
        lw::cColorTable a, b;
        keyPalette(keys[prev], a);
        keyPalette(keys[next], b);
        const lw::PaletteEntry e = lw::BlendEntry(a[index], b[index], mix);
        std::printf("  %02u:%02u:%02u  %5u->%-5u  pal %4u", t / 3600, (t / 60) % 60,
                    t % 60, keys[prev].time, keys[next].time, keys[prev].palette);
        if (keys[prev].palette2)
            std::printf("+%-4u@%-4u", keys[prev].palette2, keys[prev].mix);
        else
            std::printf("          ");
        std::printf(" -> %4u  mix %4d  set %5u  rgb (%3u,%3u,%3u)\n",
                    keys[next].palette, mix, lw::CycleSetAt(events, t), e.r, e.g, e.b);
    }
    return 0;
}
