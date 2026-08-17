// The colour and palette-cycling classes.
//
//   cColorTable      seg24:18BA vf0, 18E9 vf1, 1917 vf2
//   cColorInfo       seg18:14EE vf0, 19ED vf2
//   cColorList       seg15:238A, a cList of cColorInfo
//   cWinColorTable   seg1:1636 vf1, seg5:15D2 vf2, seg1:1636 vf3
//   cWinAnimColors   seg5:1735 vf1, seg2:210F vf2, seg5:1843 vf3
//   cWinStatColors   the non-animating sibling
//   cColorCycleInfo  seg22:0D52 vf0, 0DCF vf1, 0E71 vf2
//   cColorCycleList  seg22:1120 vf0, 118B vf1, 122D vf2
//   cCycleEvent      seg22:0C82 vf2
//   cCycleEventList  seg15:2224, a cList of cCycleEvent
#pragma once

#include <array>
#include <cstdint>
#include <vector>

#include "lw/container.hpp"
#include "lw/object.hpp"

namespace lw {

// A Win16 PALETTEENTRY: three channels and a flags byte.
struct PaletteEntry {
    std::uint8_t r = 0, g = 0, b = 0, flags = 0;
    friend bool operator==(const PaletteEntry& a, const PaletteEntry& b) {
        return a.r == b.r && a.g == b.g && a.b == b.b && a.flags == b.flags;
    }
};

inline constexpr int kPaletteSize = 256;

// seg8:1E8E via the cFader: (A * (1000 - mix) + B * mix) / 1000, per mille.
PaletteEntry BlendEntry(const PaletteEntry& a, const PaletteEntry& b, int mix);

// cColorTable, size 8. Binary +4 is a LocalAlloc'd block of `count` four-byte
// entries, +6 the count, which cColorTable::Init at seg24:18BA defaults to 256.
// seg24:19A4 is the allocator, seg24:19E7 the free.
class cColorTable : public cObject {
public:
    void Init() override;
    void Construct() override;

    std::uint16_t Count() const { return count_; }
    void SetCount(std::uint16_t n) { count_ = n; }
    void Allocate();                                  // seg24:19A4

    PaletteEntry& operator[](std::size_t i) { return entries_[i]; }
    const PaletteEntry& operator[](std::size_t i) const { return entries_[i]; }
    const std::vector<PaletteEntry>& Entries() const { return entries_; }

    // Section 1 records are 772 bytes: a four-byte header then 256 RGB triples.
    // Verified across every .ART on this machine.
    static constexpr std::size_t kRecordBytes = 4 + kPaletteSize * 3;
    void LoadRecord(const std::uint8_t* data, std::size_t size);

    // seg24:1B0F. Rotates entries[low..high] by `shift`, in the direction given
    // by whether low is below high. shift == 0 returns immediately and shift ==
    // 1 takes a dedicated fast path at seg24:1A57.
    void RotateBand(std::int16_t low, std::int16_t high, std::int16_t shift);

private:
    std::vector<PaletteEntry> entries_;
    std::uint16_t count_ = kPaletteSize;
};

// The display palette, i.e. the master copy the original kept at DS:0x8FCE with
// its GDI handle at DS:0x8FCC and a dirty flag at DS:0x8FBE.
//
// seg4:0A60 is SetRange(start, count, src): it copies count*4 bytes into the
// master array and then calls either AnimatePalette or SetPaletteEntries
// depending on the flag at DS:0x8F6A, which records whether the display driver
// gave the program an animatable palette. Both paths write the same entries. The
// difference is that AnimatePalette recolours already-drawn pixels with no
// redraw.
class DisplayPalette {
public:
    void SetRange(std::uint16_t start, std::uint16_t count, const PaletteEntry* src);

    void SetAnimatable(bool on) { animatable_ = on; }   // DS:0x8F6A
    bool Animatable() const { return animatable_; }
    bool Dirty() const { return dirty_; }               // DS:0x8FBE
    void ClearDirty() { dirty_ = false; }

    const PaletteEntry& operator[](std::size_t i) const { return entries_[i]; }
    const std::array<PaletteEntry, kPaletteSize>& Entries() const { return entries_; }

private:
    std::array<PaletteEntry, kPaletteSize> entries_{};
    bool animatable_ = false;
    bool dirty_ = false;
};

// cWinColorTable, size 1032: the cObject header, 256 four-byte entries at
// binary +4, and an enable flag at +0x404. cWinAnimColors forwards its vf3 to
// the palette when enabled; cWinStatColors is the non-animating sibling.
class cWinColorTable : public cObject {
public:
    static constexpr std::size_t kEntries = kPaletteSize;

    bool Enabled() const { return enabled_; }
    void SetEnabled(bool on) { enabled_ = on; }

    PaletteEntry& operator[](std::size_t i) { return entries_[i]; }
    const PaletteEntry& operator[](std::size_t i) const { return entries_[i]; }

    virtual void Apply(DisplayPalette& dst, std::uint16_t start, std::uint16_t count);

protected:
    std::array<PaletteEntry, kEntries> entries_{};
    bool enabled_ = false;
};

class cWinAnimColors : public cWinColorTable {
public:
    void Apply(DisplayPalette& dst, std::uint16_t start, std::uint16_t count) override;
};

class cWinStatColors : public cWinColorTable {};

// cColorInfo, size 14: ten bytes of payload after the header.
class cColorInfo : public cObject {
public:
    void Init() override;

    std::uint16_t index = 0;
    PaletteEntry color{};
    std::uint16_t flags = 0;
};

// cColorCycleInfo, size 22: nine words cleared by Init at seg22:0D52. Field
// roles come from Advance (seg22:0F75) and from the RotateBand call site at
// seg22:1455, which passes low from binary +4, high from +6 and the shift from
// the phase at +0xC.
//
//   binary +0x04  low        binary +0x0C  phase
//   binary +0x06  high       binary +0x0E  oneshot
//   binary +0x08  rate       binary +0x10  done
//   binary +0x0A  accum      binary +0x12  spare
class cColorCycleInfo : public cObject {
public:
    void Init() override;

    // seg24:1B0F derives the extent as |high - low| + 1 and takes the rotation
    // direction from whether low is below high, so a descending pair runs the
    // band the other way.
    std::uint16_t Extent() const {
        return static_cast<std::uint16_t>((low <= high ? high - low : low - high) + 1);
    }
    bool Forward() const { return low < high; }

    // seg22:0F75, called once per engine update. Returns true when the band
    // moved. Note this is not time-scaled: the accumulator takes one step per
    // call, whatever the elapsed time, so cycling speed follows the achieved
    // frame rate. See the note on kStepThreshold.
    bool Advance();

    // seg22:0F75 compares the accumulator against this literal.
    static constexpr std::uint16_t kStepThreshold = 0x1333;   // 4915

    std::uint16_t low = 0;
    std::uint16_t high = 0;
    std::uint16_t rate = 0;
    std::uint16_t accum = 0;
    std::uint16_t phase = 0;
    std::uint16_t oneshot = 0;
    std::uint16_t done = 0;
    std::uint16_t spare0 = 0, spare1 = 0;
};

// cColorCycleList, size 22. Init at seg22:1120 clears three far pointers at
// binary +4, +8 and +0xC.
class cColorCycleList : public cObject {
public:
    void Init() override;

    std::vector<cColorCycleInfo*> active;
};

// cCycleEvent, size 10: six bytes of payload, no Init of its own.
class cCycleEvent : public cObject {
public:
    std::uint16_t a = 0, b = 0, c = 0;
};

}  // namespace lw
