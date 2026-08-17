#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/event.hpp"
#include "lw/image.hpp"
#include "lw/stream.hpp"

int main(int argc, char** argv) {
    if (argc < 2) { std::printf("usage: artevents <file.art> [month]\n"); return 2; }
    lw::cFile f; f.Init(); f.SetName(argv[1]);
    lw::cArtFile art; art.Init();
    try { f.Open(); art.Open(&f); }
    catch (const lw::Error& e) { std::printf("%s\n", e.what()); return 1; }

    const int only = argc > 2 ? std::atoi(argv[2]) : 0;
    for (int m = 1; m <= 12; ++m) {
        if (only && m != only) continue;
        const auto* r = art.Find(6, lw::EventStreamId(m));
        if (!r) continue;
        const auto blob = art.Load(*r);
        const auto ev = lw::ParseEvents(blob.data(), blob.size());
        if (ev.empty()) continue;
        std::map<int, int> kinds;
        bool mono = true;
        for (std::size_t i = 0; i < ev.size(); ++i) {
            ++kinds[ev[i].kind];
            if (i && ev[i].time < ev[i - 1].time) mono = false;
        }
        std::printf("month %2d: %4zu events, monotonic=%s, span %.1f days, %zu kinds\n",
                    m, ev.size(), mono ? "yes" : "NO",
                    ev.back().time / 86400.0, kinds.size());
        if (only) {
            // Joining an event's object id to that bitmap's dimensions says
            // what the kind is: a few pixels is a particle, a few dozen a
            // sprite, a full 345x454 the whole scene.
            for (const auto& [k, n] : kinds) {
                std::map<std::pair<int, int>, int> sizes;
                int noobj = 0;
                for (const auto& e : ev) {
                    if (e.kind != k) continue;
                    if (e.obj == lw::ArtEvent::kNone) { ++noobj; continue; }
                    const auto* br = art.Find(0, e.obj);
                    if (!br) continue;
                    const auto bb = art.Load(*br);
                    lw::cImage im;
                    im.Init();
                    if (im.LoadRecord(bb.data(), bb.size()))
                        ++sizes[{im.Width(), im.Height()}];
                }
                std::printf("    kind %2d x%-5d", k, n);
                if (noobj == n) { std::printf("  no object\n"); continue; }
                int shown = 0;
                for (auto it = sizes.begin(); it != sizes.end() && shown < 4; ++it, ++shown)
                    std::printf("  %dx%d(%d)", it->first.first, it->first.second, it->second);
                std::printf("%s\n", sizes.size() > 4 ? " ..." : "");
            }
            for (std::size_t i = 0; i < ev.size() && i < 8; ++i) {
                const auto& e = ev[i];
                std::printf("    day %2d %02d:%02d:%02d  kind %2d  arg %8d  obj %5d  param %5d\n",
                            e.Day(), e.SecondOfDay() / 3600, e.SecondOfDay() % 3600 / 60,
                            e.SecondOfDay() % 60, e.kind, e.arg, e.obj, e.param);
            }
        }
    }
    return 0;
}
