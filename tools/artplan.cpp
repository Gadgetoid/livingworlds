// Works out how to film each moment the almanac names, by measuring the scene
// rather than by classifying it by hand.
//
//   artplan <art> <month> <almanacStartSec> [almanacEndSec]
//
// Prints: startSec durationSec step loopFlag  and a line of reasoning on stderr.
//
// Two measurements decide the speed. `fast` is the median number of pixels that
// change between consecutive engine frames; `slow` is how much the frame
// changes over half an hour. A scene whose motion is the point -- rain, snow,
// fish, fireworks, fireflies -- has a high `fast` and is filmed at 1x, because
// speeding it up destroys the thing being shown. A scene that only ramps, like
// a sunrise or a moon crossing the sky, has a low `fast` and a high `slow`, and
// half an hour of it goes into half a minute. A scene with neither, like a
// rainbow sitting in the sky, is filmed at 1x as well: there is nothing to
// accelerate and running it fast just makes it flash past.
//
// Realtime means the engine's own rate. cArt::Idle accepts a frame every 62ms,
// so 16.129 output frames per second of video is 1x with nothing duplicated
// and nothing dropped; the step multiplier is then the speed outright.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/error.hpp"
#include "lw/event.hpp"
#include "lw/scene.hpp"
#include "lw/stream.hpp"

namespace {

constexpr int kClipFrames = 484;          // 30s at one engine frame per frame
// A moon takes twenty-three hours to cross, so the ceiling has to be well past
// "half an hour into half a minute" or the clip shows a moon that does not
// move. At 3000 a day and a night fit into thirty seconds.
constexpr int kMaxStep = 3000;
constexpr double kFastPixels = 0.004;     // of the frame, per engine frame
constexpr double kSlowFloor = 0.005;      // of the frame, over half an hour
constexpr int kSlowRatio = 20;            // slow change against fast change

// A pixel counts as changed only when it changes visibly. Counting any
// difference at all makes a palette ramp look like motion: a sunrise moves
// thousands of pixels by one unit per frame, which reads as a busy scene and
// gets it filmed at 1x, where nothing appears to happen. Kept low, because the
// thing it now has to find is a firework: dim sparks on a dark sky move each
// channel by well under sixteen, and at that threshold the search for the
// busiest window in July found nothing at all and aimed the camera at an empty
// minute. Rain, snow and fish
// replace pixels outright and clear this easily.
constexpr int kVisible = 5;

struct Probe {
    lw::Scene* scene;
    std::vector<std::uint8_t> a, b;
    std::size_t pixels;

    explicit Probe(lw::Scene& s) : scene(&s) {
        pixels = static_cast<std::size_t>(s.Width()) * s.Height();
        a.resize(pixels * 3);
        b.resize(pixels * 3);
    }

    int Differ(std::uint64_t at, std::uint64_t to) {
        scene->Render(at, a.data());
        scene->Render(to, b.data());
        int n = 0;
        for (std::size_t i = 0; i < a.size(); i += 3) {
            const int dr = std::abs(a[i] - b[i]);
            const int dg = std::abs(a[i + 1] - b[i + 1]);
            const int db = std::abs(a[i + 2] - b[i + 2]);
            if (std::max(dr, std::max(dg, db)) > kVisible) ++n;
        }
        return n;
    }
};

// The moment's own start. The almanac names when a thing is worth watching,
// which for a slow effect is part way through it: January's moon rise is
// listed at a time the moon is already well up, because the event that put it
// there fired hours earlier. Filming from the latest event still running at
// that time starts the clip where the effect starts.
std::uint32_t EventStart(const std::vector<lw::ArtEvent>& evs, std::uint32_t at,
                         std::uint32_t& span) {
    std::uint32_t best = at;
    bool found = false;
    span = 0;
    for (const auto& e : evs) {
        if (e.time > at || e.End() <= static_cast<std::int32_t>(at)) continue;
        if (at - e.time > 6 * 3600) continue;      // a day-long backdrop, not the subject
        if (!found || e.time > best) {
            best = e.time;
            span = static_cast<std::uint32_t>(e.End()) - e.time;
            found = true;
        }
    }
    if (found) return best;
    // Nothing is still running, which is what an effect built out of
    // instantaneous events looks like: every cFireFly event carries arg 0, so
    // its expiry is its own time and the loop above can never see one. The
    // almanac names the moment, and for these the thing it names begins at or
    // just after it -- June's fireflies are listed at 1792800 and the events
    // that make them run from 1792825 -- so film from the first one instead.
    // Aiming at the named second and padding backwards misses the whole burst.
    for (const auto& e : evs) {
        if (e.arg < 0 || e.time < at) continue;
        if (e.time - at > 30 * 60) break;
        return e.time;
    }
    return at;
}

int Median(std::vector<int>& v) {
    if (v.empty()) return 0;
    std::sort(v.begin(), v.end());
    return v[v.size() / 2];
}

}  // namespace

int main(int argc, char** argv) {
    if (argc < 4) {
        std::fprintf(stderr, "usage: artplan <art> <month> <start> [end]\n");
        return 2;
    }
    lw::cFile f;
    f.Init();
    f.SetName(argv[1]);
    lw::cArtFile art;
    art.Init();
    try { f.Open(); art.Open(&f); }
    catch (const lw::Error& e) { std::fprintf(stderr, "%s\n", e.what()); return 1; }

    const int month = std::atoi(argv[2]);
    const std::uint32_t almanac = std::strtoul(argv[3], nullptr, 10);
    const std::uint32_t named = argc > 4 ? std::strtoul(argv[4], nullptr, 10) : 0;
    // Whether a moment is a traverse to be compressed or an effect to be shown
    // at 1x is a presentation choice, not something the engine says, so it is
    // config rather than measurement. What is measured is where in the timeline
    // to point the camera and where the scene loops.
    const bool slowTitle = argc > 5 && std::string(argv[5]) == "lapse";

    lw::Scene scene;
    if (!scene.Load(art, month)) { std::fprintf(stderr, "month %d failed\n", month); return 1; }

    std::vector<lw::ArtEvent> evs;
    if (const auto* rec = art.Find(6, static_cast<std::uint16_t>(month * 1000))) {
        const auto b = art.Load(*rec);
        evs = lw::ParseEvents(b.data(), b.size());
    }

    Probe probe(scene);
    const std::uint64_t frame = lw::Scene::kFrameMs;
    const double px = static_cast<double>(probe.pixels);
    const std::uint32_t clipSeconds = kClipFrames * frame / 1000;
    (void)clipSeconds;

    std::uint32_t span = 0;
    std::uint32_t start = 0;
    int step = 1;
    const char* why = nullptr;

    if (slowTitle) {
        // A moon rise, a sunset, a developing storm: the event is the traverse,
        // so the clip starts where the traverse starts and covers as much of it
        // as thirty seconds will hold.
        start = EventStart(evs, almanac, span);
        if (almanac - start > 6 * 3600) start = almanac - 6 * 3600;
        const std::uint32_t want = span ? span : 1800;
        step = std::clamp(static_cast<int>((want + clipSeconds - 1) / clipSeconds),
                          1, kMaxStep);
        why = "timelapse: the almanac names a traverse";
    } else {
        // Everything else is filmed at 1x, and the window is put where the
        // action is rather than on the almanac's own second. July's fireworks
        // are listed at 20:42 and the first shell goes up at 20:45, three
        // minutes outside a thirty-second window aimed at the listed time.
        // Sampled over a two-second baseline, spread across the whole window a
        // clip would cover. Comparing consecutive engine frames instead finds
        // nothing in July: a firework appears, sits for one revolution of its
        // band and vanishes, so between any two adjacent frames almost nothing
        // moves, and the busiest-looking second was an empty sky.
        // Bounded to ten minutes, and a later window has to be clearly better
        // to win. Searching half an hour and taking the maximum outright walked
        // March's milky way twenty-eight minutes off the moment the almanac
        // names, which is long enough to be filming something else.
        // Churn cannot see every effect. A June firefly is one pixel and the
        // month's palette cycling moves thousands, so the search scores an
        // empty second exactly as highly as the burst and keeps the first
        // window it tried. When nothing with a usable arg is running at the
        // named second at all -- which is what an effect made of instantaneous
        // events looks like, since a cFireFly event's expiry is its own time --
        // there is nothing to score, so film from the first event instead.
        std::uint32_t evSpan = 0;
        const std::uint32_t evStart = EventStart(evs, almanac, evSpan);
        if (evStart > almanac) {
            start = evStart > 5 ? evStart - 5 : 0;
            why = "1x: nothing runs at the named second, so filmed from the "
                  "first event after it";
            goto planned;
        }
        // Churn is blind to an effect that is brief and sparse rather than
        // small: September's falling stars are cSStars on a band whose
        // revolution is 1.36s, one every six seconds, and the sweep settles on a
        // window whose only content is sky. Two rules were tried to find those
        // automatically -- take the first event that starts after the named
        // second, and score only the windows where an event starts -- and each
        // fixed some moments by breaking others, because nothing here knows
        // which event kind the almanac is naming. That belongs in clips.tsv's
        // `at` column, which exists for exactly this: presentation is config,
        // not measurement.
        std::uint32_t best = almanac > 15 ? almanac - 15 : 0;
        int bestChurn = -1;
        for (std::uint32_t at = best; at < almanac + 600; at += 10) {
            int churn = 0;
            for (int k = 0; k < 6; ++k) {
                const std::uint64_t s = (at + static_cast<std::uint32_t>(k) * 5) * 1000ull;
                churn += probe.Differ(s, s + 2000);
            }
            if (churn > bestChurn * 11 / 10) { bestChurn = churn; best = at; }
        }
        start = best > 5 ? best - 5 : 0;
        why = "1x: filmed where the scene is busiest";
    }
planned:

    // Reported for the record; the decision above does not turn on them.
    std::vector<int> fast;
    for (int i = 0; i < 24; ++i) {
        const std::uint64_t at =
            start * 1000ull + static_cast<std::uint64_t>(i) * step * 20 * frame;
        fast.push_back(probe.Differ(at, at + frame));
    }
    const int fastMedian = Median(fast);
    const int slowMedian = probe.Differ(start * 1000ull, start * 1000ull + 1800'000ull);

    // A named range is the authored length of the moment; never film past it.
    std::uint32_t frames = kClipFrames;
    if (named > start) {
        const std::uint32_t fits =
            static_cast<std::uint32_t>((named - start) * 1000ull / (frame * step));
        if (fits && fits < frames) frames = fits;
    }

    // Seamless looping, for the clips where it is achievable: find the length
    // near the target whose last frame is closest to its first. Only worth
    // reporting when the two are close enough that a cut is invisible, which is
    // the case for a scene whose only motion is a cycling band coming back
    // round to the phase it started at.
    int loop = 0;
    if (step == 1) {
        const std::uint64_t from = start * 1000ull;
        probe.scene->Render(from, probe.a.data());
        std::vector<std::uint8_t> first = probe.a;
        int bestDiff = -1;
        std::uint32_t bestFrames = 0;
        for (int n = kClipFrames * 2 / 3; n <= kClipFrames * 4 / 3; ++n) {
            probe.scene->Render(from + static_cast<std::uint64_t>(n) * frame,
                                probe.b.data());
            int d = 0;
            for (std::size_t i = 0; i < first.size(); i += 3)
                if (first[i] != probe.b[i]) ++d;
            if (bestDiff < 0 || d < bestDiff) { bestDiff = d; bestFrames = n; }
        }
        if (bestDiff >= 0 && bestDiff < 0.002 * px) {
            frames = bestFrames;
            loop = 1;
            std::fprintf(stderr, "  loops after %u frames, %d px apart\n",
                         bestFrames, bestDiff);
        }
    }

    std::fprintf(stderr,
                 "  almanac %u -> start %u (offset %+d s, span %us), fast %d (%.2f%%), "
                 "slow %d (%.1f%%), step %d, %s\n",
                 almanac, start, static_cast<int>(start) - static_cast<int>(almanac), span, fastMedian,
                 100.0 * fastMedian / px, slowMedian, 100.0 * slowMedian / px,
                 step, why);
    // One sample per engine frame the step skips, up to a useful ceiling: a
    // clip that jumps three minutes between frames wants the interval blurred,
    // a 1x clip wants the frame the engine actually produced.
    const int samples = std::clamp(step / 4, 1, 8);
    std::printf("%u %u %d %d %d\n", start, frames, step, loop, samples);
    return 0;
}
