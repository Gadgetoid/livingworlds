#include "lw/event.hpp"

#include <algorithm>

namespace lw {

namespace {

struct Reader {
    const std::uint8_t* data;
    std::size_t size;
    std::size_t pos = 0;

    bool Has(std::size_t n) const { return pos + n <= size; }
    std::uint16_t U16() {
        const std::uint16_t v =
            static_cast<std::uint16_t>(data[pos] | (data[pos + 1] << 8));
        pos += 2;
        return v;
    }
    std::int16_t I16() { return static_cast<std::int16_t>(U16()); }
    std::uint32_t U32() {
        const std::uint32_t v = static_cast<std::uint32_t>(data[pos]) |
                                (static_cast<std::uint32_t>(data[pos + 1]) << 8) |
                                (static_cast<std::uint32_t>(data[pos + 2]) << 16) |
                                (static_cast<std::uint32_t>(data[pos + 3]) << 24);
        pos += 4;
        return v;
    }
};

}  // namespace

std::vector<ArtEvent> ParseEvents(const std::uint8_t* data, std::size_t size) {
    std::vector<ArtEvent> out;
    if (size < 2) return out;
    Reader r{data, size};
    const std::size_t count = r.U16();
    out.reserve(count);
    for (std::size_t i = 0; i < count; ++i) {
        if (!r.Has(ArtEvent::kRecordSize)) break;
        ArtEvent e;
        e.time = r.U32();
        e.kind = r.U16();
        e.arg = static_cast<std::int32_t>(r.U32());
        e.obj = r.U16();
        e.param = r.U16();
        out.push_back(e);
    }
    return out;
}

// seg18:1673.
std::vector<ColorKey> ParseColorKeys(const std::uint8_t* data, std::size_t size) {
    std::vector<ColorKey> out;
    if (size < 2) return out;
    Reader r{data, size};
    const std::size_t count = r.U16();
    out.reserve(count);
    for (std::size_t i = 0; i < count; ++i) {
        if (!r.Has(2)) break;
        ColorKey k;
        const std::int16_t id = r.I16();
        if (id < 0) {
            if (!r.Has(4)) break;
            k.palette = static_cast<std::uint16_t>(-id);
            k.palette2 = r.U16();
            k.mix = r.U16();
        } else {
            k.palette = static_cast<std::uint16_t>(id);
        }
        if (!r.Has(4)) break;
        k.time = r.U32();
        out.push_back(k);
    }
    std::stable_sort(out.begin(), out.end(),
                     [](const ColorKey& a, const ColorKey& b) { return a.time < b.time; });
    return out;
}

// seg22:0A10 with the element load at seg22:0D12.
std::vector<CycleEvent> ParseCycleEvents(const std::uint8_t* data, std::size_t size) {
    std::vector<CycleEvent> out;
    if (size < 2) return out;
    Reader r{data, size};
    const std::size_t count = r.U16();
    out.reserve(count);
    for (std::size_t i = 0; i < count; ++i) {
        if (!r.Has(CycleEvent::kRecordSize)) break;
        CycleEvent e;
        e.set = r.U16();
        e.time = r.U32();
        out.push_back(e);
    }
    std::stable_sort(out.begin(), out.end(),
                     [](const CycleEvent& a, const CycleEvent& b) { return a.time < b.time; });
    return out;
}

// seg22:0AF4. The engine scans forwards keeping the previous element and stops
// at the first whose time is past `t`, so a tie at `t` selects that element.
std::uint16_t CycleSetAt(const std::vector<CycleEvent>& events, std::uint32_t t) {
    const CycleEvent* hit = nullptr;
    for (const CycleEvent& e : events) {
        if (e.time > t) break;
        hit = &e;
    }
    return hit ? hit->set : 0xFFFF;
}

// seg15:185E.
int Progress(std::uint32_t a, std::uint32_t t, std::uint32_t b) {
    if (a > b) return 0;
    if (t <= a) return 0;
    if (t >= b) return 1000;
    return static_cast<int>((static_cast<std::uint64_t>(t - a) * 1000) / (b - a));
}

// seg15:1140, 0x11B8 to 0x1245.
bool BracketColorKeys(const std::vector<ColorKey>& keys, std::uint32_t t,
                      std::size_t& prev, std::size_t& next) {
    if (keys.empty()) return false;
    const std::size_t n = keys.size();
    next = 0;
    if (keys[0].time >= t) {
        prev = 0;
        return true;
    }
    for (std::size_t i = 1; i < n; ++i) {
        next = i;
        if (keys[i].time >= t) {
            prev = i - 1;
            return true;
        }
        if (i == n - 1) {
            prev = i;
            return true;
        }
    }
    // Reached only when the list has one key, which the walk above already
    // handled unless that key is before `t`; the engine leaves `prev` at
    // whatever the stack held, so pin it to the one key there is.
    prev = next = n - 1;
    return true;
}

}  // namespace lw
