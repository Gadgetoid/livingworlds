// Opens an .ART through the ported cArtFile and prints its directory.
#include <cstdio>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/image.hpp"
#include "lw/error.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 2) {
        std::printf("usage: artinfo <file.art>\n");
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
        std::printf("%s: %s\n", argv[1], e.what());
        return 1;
    }
    std::printf("%s\n  subtype %u, %u scenes, %s\n", argv[1], art.Subtype(),
                art.Scenes(), file.LittleEndian() ? "little-endian" : "big-endian");
    for (int i = 0; i < lw::cArtFile::kSections; ++i) {
        const int n = art.Count(i);
        if (!n) continue;
        const auto& s = art.Section(i);
        std::printf("  section %d: %4d records, ids %u..%u, %u..%u bytes\n", i, n,
                    s.front().id, s.back().id, s.front().size, s.back().size);
    }
    int ok = 0, bad = 0, d1 = 0, d8 = 0;
    for (const auto& rec : art.Section(0)) {
        const auto blob = art.Load(rec);
        lw::cImage img;
        img.Init();
        if (img.LoadRecord(blob.data(), blob.size())) {
            ++ok;
            (img.Depth() == 1 ? d1 : d8)++;
        } else {
            ++bad;
        }
    }
    std::printf("  section 0: %d bitmaps decoded exactly (%d at 8bpp, %d at 1bpp), %d failed\n",
                ok, d8, d1, bad);

    int pal = 0, white = 0;
    for (const auto& rec : art.Section(1)) {
        const auto blob = art.Load(rec);
        lw::cColorTable t;
        t.Init();
        t.Construct();
        t.LoadRecord(blob.data(), blob.size());
        ++pal;
        for (int i = 0; i < lw::kPaletteSize; ++i)
            if (t[i].r == 255 && t[i].g == 255 && t[i].b == 255) ++white;
    }
    std::printf("  section 1: %d palettes, %d pure-white entries total\n", pal, white);
    return 0;
}
