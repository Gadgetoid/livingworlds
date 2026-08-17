// cWorkList's typed-array loader, the event stream, the palette timeline and
// the cycling schedule.
//
// seg22:0810 is the shared loader for every cWorkList subclass:
//
//   count = stream.ReadU16()             -> binary +0x08
//   bytes = count * recordSize           -> recordSize is a u32 at binary +0x0A
//   buf->SetSize(bytes); lock; read; unlock; buf->SetByteOrder(stream's flag)
//
// so cWorkList is { cHandle* buf; u16 count; u32 recordSize; }, which is the
// 14 bytes the RTTI declares. The record size is per instance, set by whichever
// subclass constructed it, which is why one loader serves several sections.
//
// The section each list comes from is fixed by the wrapper that opens it. Each
// wrapper calls cArtFile::vf3(section, id) with a literal:
//
//   seg24:124F section 0 bitmap        seg24:130C section 7 cycle events
//   seg24:17C9 section 1 palette       seg24:13C9 section 6 events
//   seg24:170C section 2 cycle set     seg24:14CC section 8 point
//   seg24:1192 section 3 colour list   seg24:164F section 4 point list
#pragma once

#include <cstdint>
#include <vector>

#include "lw/artfile.hpp"

namespace lw {

// Section 6 records are one per month, ids 1000 * month, and hold 14-byte
// events. Verified: (size - 2) / count is exactly 14 for all twelve.
// Field offsets are fixed by the readers: cArtEvent::Time (seg23:0778) returns
// the u32 at object +4, cArtEvent::Kind (seg23:0795) the u16 at +8,
// cGraphic::Attach (seg10:15C5) adds the i32 at +0x0A to the time, and
// cTOver::Load reads the u16 at +0x10. An object is the four-byte cObject
// header followed by the record, so those are record offsets 0, 4, 6 and 12.
struct ArtEvent {
    std::uint32_t time = 0;    // seconds since 00:00 on day 1 of the month
    std::uint16_t kind = 0;
    std::int32_t  arg = 0;     // duration, signed
    std::uint16_t obj = 0;     // 0xFFFF when the event carries no object
    std::uint16_t param = 0;

    static constexpr std::size_t kRecordSize = 14;
    static constexpr std::uint16_t kNone = 0xFFFF;

    // cGraphic::Attach at seg10:15C5 stores `time + arg` as the effect's
    // expiry, and every effect's Update compares it against the scene clock as
    // a signed long: cTOver::Update (seg22:0623) stays alive while
    // `expiry >= now`. The sum is deliberately not clamped, so an event whose
    // arg is negative expires before it starts and never runs.
    std::int32_t End() const {
        return static_cast<std::int32_t>(time) + arg;
    }

    // cMonth::PumpEvents at seg15:198F, the guard at 0x1A76. An event with a
    // duration spawns while it is still inside it; an instantaneous event
    // (arg == 0) spawns only if the pump reaches it within twenty seconds,
    // which is what stops a scene joined mid-timeline from firing every past
    // flash at once.
    static constexpr std::int32_t kCatchUp = 20;

    bool LiveAt(std::uint32_t now) const {
        if (time > now) return false;
        const std::int32_t n = static_cast<std::int32_t>(now);
        if (End() >= n) return true;
        return arg == 0 && n - static_cast<std::int32_t>(time) < kCatchUp;
    }

    int Day() const { return static_cast<int>(time / 86400) + 1; }
    int SecondOfDay() const { return static_cast<int>(time % 86400); }
};

std::vector<ArtEvent> ParseEvents(const std::uint8_t* data, std::size_t size);

// Section 6 id for a month, 1 through 12.
inline std::uint16_t EventStreamId(int month) {
    return static_cast<std::uint16_t>(month * 1000);
}

// The palette timeline is section 3, loaded by cColorList::LoadFromStream at
// seg18:1673 into cMonth+0x2C. Each key is a cColorInfo:
//
//   count = ReadU16()
//   repeat count:
//     palette = ReadU16()                    -> binary +0x08
//     if (int16)palette < 0:                    a negative id flags a blend
//         palette = -palette
//         palette2 = ReadU16()               -> binary +0x0A
//         mix      = ReadU16()               -> binary +0x0C
//     time = ReadU32()                       -> binary +0x04
//
// so a key holds either one palette or two and a per-mille mix between them.
// Every one of the twelve records is consumed exactly, byte for byte, by that
// reader; January carries 630 keys of which 60 are blends.
//
// This is not section 7. Section 7 is the cycling schedule below, and it
// happens to hold (u16 id, u32 time) pairs whose ids also resolve in section 1,
// which is why reading it as the palette timeline produced a picture rather
// than an error. It selects from the wrong id space: January's section 7 names
// sets 1000 to 1024 while its palette timeline names palettes 1000 to 1073, so
// every evening and night palette was unreachable and the slots those palettes
// fill stayed at whatever the daytime palette had in them.
struct ColorKey {
    std::uint32_t time = 0;
    std::uint16_t palette = 0;
    std::uint16_t palette2 = 0;   // 0 when the key names a single palette
    std::uint16_t mix = 0;        // per mille, palette -> palette2
};

std::vector<ColorKey> ParseColorKeys(const std::uint8_t* data, std::size_t size);

// Section 7, loaded by cCycleEventList::LoadFromStream at seg22:0A10 into
// cMonth+0x3C. Each record is `u16 set` at binary +4 and `u32 time` at +6; the
// set indexes section 2, whose records cArtFile::LoadCycleSet (seg24:0858)
// turns into a cColorCycleList of bands.
struct CycleEvent {
    std::uint32_t time = 0;
    std::uint16_t set = 0;

    static constexpr std::size_t kRecordSize = 6;
};

std::vector<CycleEvent> ParseCycleEvents(const std::uint8_t* data, std::size_t size);

// seg22:0AF4. The set named by the last event at or before `t`, or 0xFFFF.
std::uint16_t CycleSetAt(const std::vector<CycleEvent>& events, std::uint32_t t);

// seg15:185E. Per mille of the way from `a` to `b` at `t`, clamped, and zero
// when the bracket is empty or inverted.
int Progress(std::uint32_t a, std::uint32_t t, std::uint32_t b);

// seg15:1140's opening walk. `next` is the first key whose time is at or after
// `t` and `prev` is the one stored immediately before it; when `t` precedes the
// first key or follows the last, both collapse onto that key. Returns false only
// for an empty list.
//
// `prev` is the key at `next - 1` and not "the last key earlier than `t`". The
// two differ wherever the list stores several keys at one time, which it does
// 523 times, and that is the idiom for a step in an interpolated timeline: the
// first key ends the outgoing ramp and the second starts the next. The walk
// takes the first of the pair for the whole of that second, so a scene really
// does hold the outgoing palette for one second before it cuts.
//
// The list is **not** sorted. The walk is over file order, so a key stored out
// of order is one the engine can never select, because the walk has already
// stopped at something later. March, April, August and October each store a few
// half a day out of place; sorting them on load hands those keys back and moves
// the palette for 3.3% of March, 1.5% of August and 1.2% of October.
// `stepAtKey` is a DEVIATION from the binary, and the only one in the engine
// layer. It changes the walk's test from "at or after `t`" to "strictly after",
// which matters in exactly one situation: several keys sharing a time.
//
// There, the engine spends the whole of that second on the *first* key of the
// group -- the one that ends the outgoing ramp -- and only steps to the last one
// the second after. September's ocean rain storm is the case that shows it. The
// file steps 9032 -> 9034 at t=399600 and spawns the rain sheet at the same
// second, and 9032 holds indices 167..191, which is what bitmap 9001 paints the
// rain in, as pure white: the placeholder the art uses for "this effect is not
// running". So the first sixteen frames of the storm are hard white streaks.
//
// With `stepAtKey` the group's last key is in force from the named second, which
// is plainly what the author meant by writing two keys at one time. Where a time
// carries only one key the two agree exactly: the engine takes it as `next` with
// a mix of 1000, this takes it as `prev` with a mix of 0, and both resolve to
// that key's palette.
bool BracketColorKeys(const std::vector<ColorKey>& keys, std::uint32_t t,
                      std::size_t& prev, std::size_t& next, bool stepAtKey = false);

}  // namespace lw
