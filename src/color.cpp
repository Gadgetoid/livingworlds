#include "lw/color.hpp"

#include <algorithm>
#include <cstdlib>
#include <cstring>

namespace lw {

// ---- cColorTable ------------------------------------------------------------

void cColorTable::Init() {
    entries_.clear();
    count_ = kPaletteSize;
}

void cColorTable::Construct() { Allocate(); }

void cColorTable::Allocate() {
    entries_.assign(count_, PaletteEntry{});
}

// seg24:1C0F: a version word, an entry count, then that many three-byte
// entries written at a stride of four with the fourth byte set to 1, which is
// PC_RESERVED so GDI will animate the slot.
void cColorTable::LoadRecord(const std::uint8_t* data, std::size_t size) {
    if (size < 4) return;
    const std::uint16_t count =
        static_cast<std::uint16_t>(data[2] | (data[3] << 8));
    if (count != count_) { count_ = count; Allocate(); }
    if (entries_.size() < count_) Allocate();
    const std::size_t triples = std::min<std::size_t>((size - 4) / 3, count_);
    for (std::size_t i = 0; i < triples; ++i) {
        const std::uint8_t* p = data + 4 + i * 3;
        entries_[i] = PaletteEntry{p[0], p[1], p[2], 1};
    }
}

// ---- DisplayPalette ---------------------------------------------------------

void DisplayPalette::SetRange(std::uint16_t start, std::uint16_t count,
                              const PaletteEntry* src) {
    if (!src || start >= kPaletteSize) return;
    const std::uint16_t n =
        static_cast<std::uint16_t>(std::min<int>(count, kPaletteSize - start));
    std::memcpy(entries_.data() + start, src, static_cast<std::size_t>(n) * 4);
    dirty_ = true;
}

// ---- cWinColorTable ---------------------------------------------------------

void cWinColorTable::Apply(DisplayPalette& dst, std::uint16_t start,
                           std::uint16_t count) {
    if (start >= kEntries) return;
    dst.SetRange(start, count, entries_.data() + start);
}

void cWinAnimColors::Apply(DisplayPalette& dst, std::uint16_t start,
                           std::uint16_t count) {
    if (!enabled_) return;
    cWinColorTable::Apply(dst, start, count);
}

// ---- cColorInfo / cycling ---------------------------------------------------

void cColorInfo::Init() {
    index = 0;
    color = PaletteEntry{};
    flags = 0;
}

void cColorTable::RotateBand(std::int16_t low, std::int16_t high, std::int16_t shift) {
    if (shift == 0) return;
    const bool forward = low < high;
    const std::int16_t first = forward ? low : high;
    const std::int16_t last = forward ? high : low;
    if (first < 0 || last >= static_cast<int>(entries_.size())) return;

    const int size = last - first + 1;
    const int delta = forward ? (size - shift) : shift;
    if (size <= 1) return;

    std::vector<PaletteEntry> tmp(entries_.begin() + first, entries_.begin() + last + 1);
    for (int i = 0; i < size; ++i) {
        const int src = ((i + delta) % size + size) % size;
        entries_[first + i] = tmp[src];
    }
}

bool cColorCycleInfo::Advance() {
    if (done) return false;
    accum = static_cast<std::uint16_t>(accum + rate);
    if (accum < kStepThreshold) return false;
    accum = static_cast<std::uint16_t>(accum - kStepThreshold);
    ++phase;
    const int limit = std::abs(static_cast<int>(low) - static_cast<int>(high));
    if (phase > limit) {
        phase = 0;
        if (oneshot) done = 1;
    }
    return true;
}

void cColorCycleInfo::Init() {
    low = high = rate = accum = phase = oneshot = done = 0;
    spare0 = spare1 = 0;
}

void cColorCycleList::Init() { active.clear(); }

}  // namespace lw
