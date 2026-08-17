// Renders one section 0 bitmap with one section 1 palette, end to end through
// the ported container reader, RLE decoder and colour table.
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
    if (argc < 5) {
        std::printf("usage: artshot <file.art> <bitmapId> <paletteId> <out.png>\n");
        return 2;
    }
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

    const auto* brec = art.Find(0, static_cast<std::uint16_t>(std::atoi(argv[2])));
    const auto* prec = art.Find(1, static_cast<std::uint16_t>(std::atoi(argv[3])));
    if (!brec || !prec) {
        std::printf("no such bitmap or palette\n");
        return 1;
    }

    lw::cImage img;
    img.Init();
    const auto bblob = art.Load(*brec);
    if (!img.LoadRecord(bblob.data(), bblob.size())) {
        std::printf("bitmap %s failed to decode\n", argv[2]);
        return 1;
    }

    lw::cColorTable pal;
    pal.Init();
    pal.Construct();
    const auto pblob = art.Load(*prec);
    pal.LoadRecord(pblob.data(), pblob.size());

    const int w = img.Width(), h = img.Height();

    // Optional overlay: artshot <art> <id> <pal> <out> [overlayId [x y]].
    // Placement lives in the effect objects, which are unread, so x and y
    // default to the origin and are a caller decision here.
    std::vector<std::uint8_t> surface(static_cast<std::size_t>(w) * h);
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x)
            surface[static_cast<std::size_t>(y) * w + x] = img.PixelAt(x, y);

    if (argc > 5) {
        const auto* orec = art.Find(0, static_cast<std::uint16_t>(std::atoi(argv[5])));
        if (orec) {
            lw::cImage ov;
            ov.Init();
            const auto ob = art.Load(*orec);
            if (ov.LoadRecord(ob.data(), ob.size())) {
                const int ox = argc > 6 ? std::atoi(argv[6]) : 0;
                const int oy = argc > 7 ? std::atoi(argv[7]) : 0;
                ov.DrawOnto(surface.data(), w, h, ox, oy);
                std::printf("overlay %s: %dx%d at %dbpp placed at %d,%d\n", argv[5],
                            ov.Width(), ov.Height(), ov.Depth(), ox, oy);
            }
        }
    }

    std::vector<std::uint8_t> rgb(static_cast<std::size_t>(w) * h * 3);
    for (int y = 0; y < h; ++y) {
        for (int x = 0; x < w; ++x) {
            const std::uint8_t idx = surface[static_cast<std::size_t>(y) * w + x];
            const lw::PaletteEntry& e = img.Depth() == 1 ? pal[idx ? 255 : 0] : pal[idx];
            const std::size_t o = (static_cast<std::size_t>(y) * w + x) * 3;
            rgb[o] = e.r; rgb[o + 1] = e.g; rgb[o + 2] = e.b;
        }
    }
    if (!lw::WritePng(argv[4], w, h, rgb.data())) return 1;
    std::printf("%s: %dx%d at %dbpp -> %s\n", argv[2], w, h, img.Depth(), argv[4]);
    return 0;
}
