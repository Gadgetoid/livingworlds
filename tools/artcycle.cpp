// Runs the palette-cycling model over a real scene and writes frames.
//
// Section 2 records declare the cycling bands: u16 zero, u16 count, then count
// six-byte (low, high, rate) triples. Each engine update calls Advance on every
// band and rotates the colour table by the band's phase, exactly as seg22:1425
// does before handing the table to the display palette.
#include <cstdio>
#include <cstdlib>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/error.hpp"
#include "lw/image.hpp"
#include "lw/png.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 6) {
        std::printf("usage: artcycle <file.art> <id> <updates> <frames> <prefix>\n");
        return 2;
    }
    const int id = std::atoi(argv[2]);
    const int updates = std::atoi(argv[3]);
    const int frames = std::atoi(argv[4]);

    lw::cFile file;
    file.Init();
    file.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try {
        file.Open();
        art.Open(&file);
    } catch (const lw::Error& e) {
        std::printf("%s\n", e.what());
        return 1;
    }

    const auto* brec = art.Find(0, static_cast<std::uint16_t>(id));
    const auto* prec = art.Find(1, static_cast<std::uint16_t>(id));
    const auto* crec = art.Find(2, static_cast<std::uint16_t>(id));
    if (!brec || !prec) { std::printf("no bitmap/palette %d\n", id); return 1; }

    lw::cImage img;
    img.Init();
    const auto bb = art.Load(*brec);
    img.LoadRecord(bb.data(), bb.size());

    lw::cColorTable pal;
    pal.Init();
    pal.Construct();
    const auto pb = art.Load(*prec);
    pal.LoadRecord(pb.data(), pb.size());
    const std::vector<lw::PaletteEntry> base(pal.Entries());

    std::vector<lw::cColorCycleInfo> bands;
    if (crec) {
        const auto cb = art.Load(*crec);
        auto rd = [&cb](std::size_t o) {
            return static_cast<std::uint16_t>(cb[o] | (cb[o + 1] << 8));
        };
        const int n = rd(2);
        for (int i = 0; i < n && 4 + i * 6 + 6 <= static_cast<int>(cb.size()); ++i) {
            lw::cColorCycleInfo c;
            c.Init();
            c.low = rd(4 + i * 6);
            c.high = rd(6 + i * 6);
            c.rate = rd(8 + i * 6);
            bands.push_back(c);
        }
    }
    std::printf("id %d: %dx%d, %zu cycling bands\n", id, img.Width(), img.Height(),
                bands.size());
    for (const auto& c : bands)
        std::printf("   band %3u..%-3u rate %5u  extent %2u  %s\n", c.low, c.high,
                    c.rate, c.Extent(), c.Forward() ? "forward" : "reverse");

    const int w = img.Width(), h = img.Height();
    std::vector<std::uint8_t> rgb(static_cast<std::size_t>(w) * h * 3);
    for (int f = 0; f < frames; ++f) {
        for (int u = 0; u < updates; ++u)
            for (auto& c : bands) c.Advance();

        // Rebuild from the untouched palette, then apply each band's phase.
        for (int i = 0; i < lw::kPaletteSize; ++i) pal[i] = base[i];
        for (const auto& c : bands)
            pal.RotateBand(static_cast<std::int16_t>(c.low),
                           static_cast<std::int16_t>(c.high),
                           static_cast<std::int16_t>(c.phase));

        for (int y = 0; y < h; ++y)
            for (int x = 0; x < w; ++x) {
                const lw::PaletteEntry& e = pal[img.PixelAt(x, y)];
                const std::size_t o = (static_cast<std::size_t>(y) * w + x) * 3;
                rgb[o] = e.r; rgb[o + 1] = e.g; rgb[o + 2] = e.b;
            }
        char path[512];
        std::snprintf(path, sizeof path, "%s%02d.png", argv[5], f);
        lw::WritePng(path, w, h, rgb.data());
    }
    std::printf("wrote %d frames\n", frames);
    return 0;
}
