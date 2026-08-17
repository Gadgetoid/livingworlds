#include "lw/cycling.hpp"

#include <algorithm>

namespace lw {
namespace {

// The frame gate in cArt::Idle (seg23:103B), and the scene clock runs at 1.0x
// real time, so a scene time is a frame number.
constexpr std::uint64_t kFrameMs = 62;

struct Band {
    std::uint16_t low = 0, high = 0, rate = 0;
    bool operator==(const Band& o) const {
        return low == o.low && high == o.high && rate == o.rate;    // seg22:0FFB
    }
};

std::vector<Band> LoadSet(cArtFile& art, std::uint16_t set) {
    std::vector<Band> out;
    const auto* rec = art.Find(2, set);
    if (!rec) return out;
    const auto b = art.Load(*rec);                                  // seg22:17A1
    auto rd = [&b](std::size_t o) {
        return static_cast<std::uint16_t>(b[o] | (b[o + 1] << 8));
    };
    const int n = b.size() >= 4 ? rd(2) : 0;
    for (int i = 0; i < n && 4 + i * 6 + 6 <= static_cast<int>(b.size()); ++i)
        out.push_back(Band{rd(4 + i * 6), rd(6 + i * 6), rd(8 + i * 6)});
    return out;
}

// One live band while the timeline is being built: the three words that identify
// it, the running state Advance keeps, and the index of the BandLife it is
// filling in.
struct Running {
    Band band;
    std::uint16_t accum = 0;
    std::uint16_t phase = 0;
    bool oneshot = false;                                           // binary +0x0E
    bool done = false;                                              // binary +0x10
    std::size_t life = 0;
};

std::uint16_t ExtentOf(const Band& b) {
    return static_cast<std::uint16_t>((b.low <= b.high ? b.high - b.low
                                                       : b.low - b.high) + 1);
}

}  // namespace

void CyclingTimeline::Build(cArtFile& art, const std::vector<CycleEvent>& schedule,
                            std::uint32_t seekTime, std::uint64_t seekFrame,
                            std::uint64_t lastFrame) {
    lives_.clear();
    if (schedule.empty()) return;

    std::vector<Running> live;
    std::vector<Band> pending;
    bool installing = false;
    int installPhase = 0, cursor = 0, savedCount = 0;
    std::uint64_t frame = seekFrame;

    // seg22:0F75, one call. Returns whether the band moved, which the caller
    // does not need here; what matters is that a marked band stops on the wrap.
    auto advance = [&](Running& r) {
        if (r.done) return;
        r.accum = static_cast<std::uint16_t>(r.accum + r.band.rate);
        if (r.accum < cColorCycleInfo::kStepThreshold) return;
        r.accum = static_cast<std::uint16_t>(r.accum - cColorCycleInfo::kStepThreshold);
        ++r.phase;
        if (r.phase >= ExtentOf(r.band)) {
            r.phase = 0;
            if (r.oneshot) {
                r.done = true;
                lives_[r.life].stop = frame;
            }
        }
    };

    // The same walk with `n` folded into one division, for the stretches between
    // schedule entries where nothing but the offsets changes. A band can only be
    // marked while an install is in flight and every mark is cleared by the time
    // one finishes, so no band reaches this with `oneshot` set and the wrap
    // needs no special case.
    auto advanceBy = [&](Running& r, std::uint64_t n) {
        if (r.done || r.band.rate == 0 || n == 0) return;
        const std::uint64_t total = r.accum + n * r.band.rate;
        const std::uint64_t steps = total / cColorCycleInfo::kStepThreshold;
        r.accum = static_cast<std::uint16_t>(total % cColorCycleInfo::kStepThreshold);
        const std::uint16_t extent = ExtentOf(r.band);
        if (extent) r.phase = static_cast<std::uint16_t>((r.phase + steps) % extent);
    };

    // seg22:19AA, one step.
    auto stepInstall = [&]() {
        if (!installing) return;
        if (installPhase == 0) {
            if (cursor >= savedCount) { installPhase = 1; return; }
            Running& r = live[static_cast<std::size_t>(cursor)];
            const bool kept = std::find(pending.begin(), pending.end(), r.band) !=
                              pending.end();
            if (!kept) r.oneshot = true;                            // WatchForWrap
            ++cursor;
            return;
        }
        if (installPhase == 1) {
            bool outstanding = false;
            for (std::size_t i = 0; i < live.size();) {
                if (live[i].oneshot) {
                    outstanding = true;
                    if (live[i].done) {
                        lives_[live[i].life].end = frame + 1;
                        live.erase(live.begin() + static_cast<long>(i));
                        continue;
                    }
                }
                ++i;
            }
            if (outstanding) return;
            installPhase = 2;
            cursor = 0;
            savedCount = static_cast<int>(pending.size());
            return;
        }
        if (cursor >= savedCount) {
            installing = false;
            pending.clear();
            return;
        }
        const Band& b = pending[static_cast<std::size_t>(cursor)];
        const bool already = std::any_of(live.begin(), live.end(),
                                         [&b](const Running& r) { return r.band == b; });
        if (!already) {
            BandLife life;
            life.low = b.low;
            life.high = b.high;
            life.rate = b.rate;
            life.birth = frame;
            lives_.push_back(life);
            Running r;
            r.band = b;
            r.life = lives_.size() - 1;
            live.push_back(r);
        }
        ++cursor;
    };

    auto runTo = [&](std::uint64_t target) {
        while (installing && frame < target) {
            ++frame;
            for (Running& r : live) advance(r);
            stepInstall();
        }
        if (frame >= target) return;
        const std::uint64_t skip = target - frame;
        for (Running& r : live) advanceBy(r, skip);
        frame = target;
    };

    // seg15:1CA2. The seek loads the set in force outright, through
    // cColorCycleList::LoadFromStream, which clears the list and constructs each
    // band at offset zero. Nothing is migrated and nothing survives.
    for (const Band& b : LoadSet(art, CycleSetAt(schedule, seekTime))) {
        BandLife life;
        life.low = b.low;
        life.high = b.high;
        life.rate = b.rate;
        life.birth = seekFrame;
        lives_.push_back(life);
        Running r;
        r.band = b;
        r.life = lives_.size() - 1;
        live.push_back(r);
    }

    for (const CycleEvent& e : schedule) {
        // seg22:0BF1, strictly after: the entry the seek landed inside has
        // already been loaded and is not installed a second time.
        if (e.time <= seekTime) continue;
        runTo(e.time * 1000ull / kFrameMs);
        // seg22:18CC. A new set cancels any install still in flight; the marks
        // phase 0 has already handed out are not taken back, so a band marked by
        // the cancelled install still dies at its next wrap even if the new set
        // keeps it. That is what the code does.
        pending = LoadSet(art, e.set);
        installing = true;
        installPhase = 0;
        cursor = 0;
        savedCount = static_cast<int>(live.size());
    }
    runTo(lastFrame);
}

void CyclingTimeline::LiveAt(std::uint64_t frame,
                             std::vector<const BandLife*>& out) const {
    out.clear();
    for (const BandLife& b : lives_)
        if (b.LiveAt(frame)) out.push_back(&b);
}

const BandLife* CyclingTimeline::FindByEndpoint(int key, std::uint64_t frame) const {
    for (const BandLife& b : lives_)
        if (b.LiveAt(frame) && (b.low == key || b.high == key)) return &b;
    return nullptr;
}

void CyclingTimeline::ApplyTo(cColorTable& table, std::uint64_t frame) const {
    for (const BandLife& b : lives_) {
        if (!b.LiveAt(frame)) continue;
        table.RotateBand(static_cast<std::int16_t>(b.low),
                         static_cast<std::int16_t>(b.high),
                         static_cast<std::int16_t>(b.PhaseAt(frame)));
    }
}

}  // namespace lw
