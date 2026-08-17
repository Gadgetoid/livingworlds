// The live cycling list over a whole month, as a timeline of band lifetimes.
//
// A band is not a property of the cycling set that names it. `cColorCycleList`
// keeps one live list and `Install` (seg22:18CC) does not replace it: it parks
// the new set at +0x0C and lets `StepInstall` (seg22:19AA) migrate the live list
// towards it one step per `Tick`, in three phases.
//
//   0  walk the live list. A band that does not appear in the new set gets
//      `WatchForWrap` (seg22:0FE0), which sets +0x0E so `Advance` stops it at
//      its next return to offset zero. One band per tick.
//   1  wait. Remove each marked band once it has stopped; stay here while any
//      mark is outstanding.
//   2  walk the new set. Append a copy of every band that is not already live,
//      at offset zero. One band per tick.
//
// `SameBand` (seg22:0FFB) compares low, high **and rate**, so a band whose rate
// changes between sets is a different band: the old one runs to the end of its
// revolution and dies, and a new one starts from zero. A band whose three words
// are unchanged is never touched at all, and carries its offset and accumulator
// straight through the set change.
//
// That is the part a per-set phase gets wrong. January's day runs through
// sixteen sets and its band at 140-143 rate 1689 is in most of them; it rotates
// continuously for hours, and measuring its phase from the current set's install
// restarts it several times an hour. Everything that reads a band offset reads
// it wrong with it: the cCycOver family is defined by the offset, so ghosts,
// fireworks and twinkles come up at the wrong moments as well.
//
// `cColorCycleInfo::Advance` (seg22:0F75) runs once per accepted frame. Both
// arms of `cMonth::vf4` reach it -- the paint arm through
// `cColorCycleList::Tick` and the simulation arm through either
// `cMonth::StepCycling` or `cColorCycleList::ApplyTo`, which advances the bands
// itself before re-rotating them into a rebuilt palette. The list's own gate at
// +0x08 is one `EngineTick`, which is `GetTickCount() >> 4`, so 16ms against a
// 62ms frame: it never binds. So the advance count is the frame count, and a
// band's offset is a closed form of the frame it was born on.
//
// `StepInstall` runs only from `Tick`, not from `ApplyTo`, so an install stalls
// for one frame each time the palette mix moves. That is not modelled here: it
// shifts a birth frame by a few frames out of the fifty or so an install takes,
// which is under one step of any band's rotation.
//
// Where the timeline starts is not the month's own zero. `cMonth::SeekTo`
// (seg15:1C30) runs whenever the scene starts, the month changes or the time is
// set, and its cycling step is `cArtFile::LoadCycleList` (seg24:170C), which is
// `cColorCycleList::LoadFromStream` (seg22:17A1) and **not** `Install`: it calls
// `cList::Clear` and then constructs one fresh `cColorCycleInfo` per band of the
// set in force at the seek. Every band is therefore born at the seek with offset
// and accumulator at zero, and nothing is migrated. Only the schedule entries
// the clock passes *after* the seek go through `Install`, which is
// `cMonth::StepCycleEvents` (seg15:1F5C).
//
// So a band offset is a closed form of the frames since the seek, and the seek
// is the only origin the running engine ever has. Building from the month's zero
// instead gives an offset that depends on every set change since the 1st, which
// is a state the engine is never in and which makes seeking to a moment
// unrepeatable.
#pragma once

#include <cstdint>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/event.hpp"

namespace lw {

// One band's life in the live list, timed in accepted frames since scene time
// zero. `birth` is the frame `StepInstall` appended it, `end` one past the frame
// it was removed, and `stop` the frame `Advance` froze it at offset zero because
// it had been marked and reached a wrap.
struct BandLife {
    static constexpr std::uint64_t kForever = ~0ull;

    std::uint16_t low = 0;
    std::uint16_t high = 0;
    std::uint16_t rate = 0;
    std::uint64_t birth = 0;
    std::uint64_t stop = kForever;
    std::uint64_t end = kForever;

    std::uint16_t Extent() const {
        return static_cast<std::uint16_t>((low <= high ? high - low : low - high) + 1);
    }
    bool LiveAt(std::uint64_t frame) const { return frame >= birth && frame < end; }

    // Whole steps taken by `frame`. The accumulator adds `rate` per frame and
    // sheds a step every 0x1333, which is this division.
    std::uint64_t StepsAt(std::uint64_t frame) const {
        if (rate == 0 || frame <= birth) return 0;
        const std::uint64_t f = (frame < stop ? frame : stop) - birth;
        return f * rate / cColorCycleInfo::kStepThreshold;
    }
    std::uint16_t PhaseAt(std::uint64_t frame) const {
        if (frame >= stop) return 0;
        const std::uint16_t extent = Extent();
        return extent ? static_cast<std::uint16_t>(StepsAt(frame) % extent) : 0;
    }
    // Thousandths of a step, for a caller that wants to blend across one. The
    // engine steps by whole entries and never needs this.
    std::uint64_t StepsMilliAt(std::uint64_t frame) const {
        if (rate == 0 || frame <= birth) return 0;
        const std::uint64_t f = (frame < stop ? frame : stop) - birth;
        return f * rate * 1000ull / cColorCycleInfo::kStepThreshold;
    }
    // The first frame at which `StepsAt` reaches `step`, which is the inverse of
    // the division above.
    std::uint64_t FrameOfStep(std::uint64_t step) const {
        if (rate == 0) return kForever;
        const std::uint64_t need = step * cColorCycleInfo::kStepThreshold;
        return birth + (need + rate - 1) / rate;
    }
};

class CyclingTimeline {
public:
    // The list from `seekTime` onwards. The set in force at the seek is loaded
    // outright, every band born at `seekFrame`; the schedule entries after it
    // are then installed by migration as the clock reaches them, running the
    // state machine frame by frame while an install is in flight and jumping the
    // quiet stretches in closed form. A month is a few hundred schedule entries,
    // so this is cheap enough to do on every seek and leaves every later query
    // O(bands).
    void Build(cArtFile& art, const std::vector<CycleEvent>& schedule,
               std::uint32_t seekTime, std::uint64_t seekFrame,
               std::uint64_t lastFrame);

    const std::vector<BandLife>& Lives() const { return lives_; }

    // cColorCycleList::FindBandByEndpoint (seg22:1E45): the first band in list
    // order whose low or high equals the key. Removals keep the relative order
    // and appends go to the end, so list order is creation order.
    const BandLife* FindByEndpoint(int key, std::uint64_t frame) const;

    void LiveAt(std::uint64_t frame, std::vector<const BandLife*>& out) const;

    // Rotates each live band into `table` by its offset, which is
    // cColorCycleList::ApplyTo (seg22:13C1).
    void ApplyTo(cColorTable& table, std::uint64_t frame) const;

private:
    std::vector<BandLife> lives_;
};

}  // namespace lw
