// Behavioural checks for the transcribed classes, plus a dump of the
// binary-derived class table so the port can be compared against it by eye.
#include <cstdio>
#include <cstring>

#include "lw/almanac.hpp"
#include "lw/classmap.hpp"
#include "lw/container.hpp"
#include "lw/error.hpp"
#include "lw/color.hpp"
#include "lw/engine.hpp"
#include "lw/artfile.hpp"
#include "lw/event.hpp"
#include "lw/kinds.hpp"
#include "lw/layout.hpp"
#include "lw/geometry.hpp"
#include "lw/stream.hpp"

using namespace lw;

static int g_fail = 0;

static void Check(bool ok, const char* what) {
    if (!ok) {
        std::printf("FAIL  %s\n", what);
        ++g_fail;
    }
}

// cRect defaults come from seg18:1B8C, which stores 0,0,1,1.
static void TestRect() {
    cRect r;
    r.Init();
    Check(r.Left() == 0 && r.Top() == 0 && r.Right() == 1 && r.Bottom() == 1,
          "cRect::Init defaults to (0,0,1,1)");
    Check(r.Width() == 1 && r.Height() == 1, "cRect 1x1 extent");

    cRect a(0, 0, 10, 10), b(5, 5, 20, 20), out;
    Check(out.Intersect(a, b), "cRect intersect overlapping");
    Check(out.Left() == 5 && out.Top() == 5 && out.Right() == 10 && out.Bottom() == 10,
          "cRect intersect result");
    Check(!out.Intersect(a, cRect(50, 50, 60, 60)), "cRect intersect disjoint");

    out.Union(a, b);
    Check(out.Left() == 0 && out.Right() == 20, "cRect union");

    a.Offset(3, 4);
    Check(a.Left() == 3 && a.Top() == 4 && a.Right() == 13, "cRect offset");
}

static void TestRgn() {
    cRgn rgn;
    rgn.Add(cRect(0, 0, 10, 10));
    rgn.Add(cRect(20, 20, 30, 30));
    Check(rgn.Rects().size() == 2, "cRgn accumulates rects");
    Check(rgn.Intersects(cRect(5, 5, 6, 6)), "cRgn hit");
    Check(!rgn.Intersects(cRect(12, 12, 15, 15)), "cRgn miss");
    const cRect bb = rgn.Bounds();
    Check(bb.Left() == 0 && bb.Right() == 30, "cRgn bounds");
    rgn.Offset(-5, -5);
    Check(rgn.Bounds().Left() == -5, "cRgn offset");
}

// seg6:00B8: the GlobalReAlloc path passes only the low word of the request,
// so growing a non-empty block past 64K lands on `bytes & 0xFFFF`.
static void TestHandleReallocQuirk() {
    cHandle h;
    h.Init();
    h.SetSize(0x10000 + 32);
    Check(h.Size() == 0x10000 + 32, "cHandle first alloc keeps the high word");

    cHandle g;
    g.Init();
    g.SetSize(16);
    g.SetSize(0x10000 + 32);
    Check(g.Size() == 32, "cHandle realloc truncates to the low word");

    g.SetSize(0);
    Check(g.Size() == 0, "cHandle zero frees");
}

static void TestHandleStream() {
    cHandle h;
    h.Init();
    h.SetSize(8);
    const std::uint8_t src[8] = {0x44, 0x61, 0x79, 0x21, 0x04, 0x01, 0x00, 0x00};
    h.SeekToBegin();
    h.Write(8, src);

    h.SeekToBegin();
    std::uint8_t magic[4];
    h.Read(4, magic);
    Check(std::memcmp(magic, "Day!", 4) == 0, "cHandle round-trips bytes");
    Check(h.ReadU16() == 0x0104, "cStream::ReadU16 is little-endian");
    Check(h.Tell() == 6, "cStream tracks position");

    bool threw = false;
    try {
        h.Read(64, magic);
    } catch (const Error& e) {
        threw = e.code() == ErrorCode::UnexpectedEof;
    }
    Check(threw, "cHandle read past end raises UnexpectedEof");
}

static void TestList() {
    cList l;
    l.Init();
    l.Construct();
    Check(l.Count() == 0, "cList starts empty");
    l.Add(new cPoint(1, 2));
    l.Add(new cPoint(3, 4));
    Check(l.Count() == 2, "cList counts");
    auto* p = static_cast<cPoint*>(l.At(1));
    Check(p && p->X() == 3 && p->Y() == 4, "cList::At");
    Check(l.At(9) == nullptr, "cList::At out of range");
    l.Remove(0);
    Check(l.Count() == 1, "cList::Remove");
    l.Clear();
    Check(l.Count() == 0, "cList::Clear");
}

// seg24:1B0F. An ascending band rotates one way, a descending band the other.
static void TestRotateBand() {
    lw::cColorTable t;
    t.Init();
    t.SetCount(8);
    t.Allocate();
    for (int i = 0; i < 8; ++i) t[i] = lw::PaletteEntry{static_cast<std::uint8_t>(i), 0, 0, 0};

    // seg24:1B0F ascending: delta = size - shift, so entries[first + i] takes
    // tmp[(delta + i) mod size] and the band walks toward higher indices.
    t.RotateBand(2, 5, 1);
    Check(t[2].r == 5 && t[3].r == 2 && t[4].r == 3 && t[5].r == 4,
          "ascending band rotates toward higher indices");
    Check(t[1].r == 1 && t[6].r == 6, "rotation leaves neighbours alone");

    lw::cColorTable u;
    u.Init();
    u.SetCount(8);
    u.Allocate();
    for (int i = 0; i < 8; ++i) u[i] = lw::PaletteEntry{static_cast<std::uint8_t>(i), 0, 0, 0};
    // Descending: delta = shift, giving the opposite direction.
    u.RotateBand(5, 2, 1);
    Check(u[2].r == 3 && u[3].r == 4 && u[4].r == 5 && u[5].r == 2,
          "descending band rotates the other way");

    lw::cColorTable v;
    v.Init();
    v.SetCount(4);
    v.Allocate();
    for (int i = 0; i < 4; ++i) v[i] = lw::PaletteEntry{static_cast<std::uint8_t>(i), 0, 0, 0};
    v.RotateBand(0, 3, 0);
    Check(v[0].r == 0 && v[3].r == 3, "shift of zero is a no-op");
}

// seg22:0F75. One step per call, not per unit of elapsed time.
static void TestCycleAdvance() {
    lw::cColorCycleInfo c;
    c.Init();
    c.low = 192;
    c.high = 223;
    c.rate = 1000;

    Check(c.Extent() == 32, "extent is |high - low| + 1");
    Check(c.Forward(), "low below high runs forward");

    int steps = 0;
    for (int i = 0; i < 5; ++i)
        if (c.Advance()) ++steps;
    Check(steps == 1, "rate 1000 steps once in five calls");
    Check(c.accum == 5000 - lw::cColorCycleInfo::kStepThreshold,
          "accumulator keeps the remainder");

    // Phase wraps at the extent, so a full lap returns the band to where it began.
    lw::cColorCycleInfo d;
    d.Init();
    d.low = 0;
    d.high = 3;
    d.rate = lw::cColorCycleInfo::kStepThreshold;
    int wraps = 0;
    for (int i = 0; i < 8; ++i) {
        d.Advance();
        if (d.phase == 0) ++wraps;
    }
    Check(wraps == 2, "phase wraps once per lap of the band");

    lw::cColorCycleInfo e;
    e.Init();
    e.low = 0;
    e.high = 1;
    e.rate = lw::cColorCycleInfo::kStepThreshold;
    e.oneshot = 1;
    for (int i = 0; i < 6; ++i) e.Advance();
    Check(e.done == 1, "oneshot band stops itself");
    Check(!e.Advance(), "a finished band does not advance again");
}

// seg15:185E. Zero below the bracket, 1000 above it, and zero for an inverted
// or empty bracket -- the guard at 0x1870 returns before dividing.
static void TestProgress() {
    Check(Progress(100, 50, 200) == 0, "before the bracket");
    Check(Progress(100, 100, 200) == 0, "on the lower edge");
    Check(Progress(100, 150, 200) == 500, "halfway");
    Check(Progress(100, 200, 200) == 1000, "on the upper edge");
    Check(Progress(100, 900, 200) == 1000, "past the bracket");
    Check(Progress(200, 250, 100) == 0, "inverted bracket");
    // A zero-width bracket falls out of the two edge tests before the divide:
    // below it reads as 0, at or above it as 1000.
    Check(Progress(100, 50, 100) == 0, "zero-width bracket from below");
    Check(Progress(100, 150, 100) == 1000, "zero-width bracket from above");
}

// seg8:1E8E through seg24:1E3A and seg24:1DDA: each channel is widened to
// 16 bits by (b << 8) + b, mixed per mille, then narrowed by >> 8.
static void TestBlendEntry() {
    const PaletteEntry a{0, 100, 255, 1}, b{255, 200, 0, 1};
    Check(BlendEntry(a, b, 0) == a, "mix zero is the first table");
    Check(BlendEntry(a, b, 1000) == b, "mix one thousand is the second");
    const PaletteEntry mid = BlendEntry(a, b, 500);
    Check(mid.r == 127 && mid.b == 127, "halfway between 0 and 255");
    Check(mid.g == 150, "halfway between 100 and 200");
    Check(mid.flags == 1, "cColorTable::SetEntry marks the slot reserved");
}

// seg18:1673. A key is `u16 palette` then `u32 time`, except that a negative
// palette id means the id is its magnitude and a second palette and a mix
// follow before the time.
static void TestColorKeys() {
    const std::uint8_t rec[] = {
        3, 0,                                    // count
        0xE8, 0x03, 0x00, 0x00, 0x00, 0x00,      // 1000 at t=0
        0x18, 0xFC, 0xE9, 0x03, 0xF4, 0x01,      // -1000 with 1001 at 500
        0x10, 0x27, 0x00, 0x00,                  //   at t=10000
        0xEA, 0x03, 0x20, 0x4E, 0x00, 0x00,      // 1002 at t=20000
    };
    const auto keys = ParseColorKeys(rec, sizeof rec);
    Check(keys.size() == 3, "three keys parsed");
    Check(keys[0].palette == 1000 && keys[0].palette2 == 0 && keys[0].time == 0,
          "plain key");
    Check(keys[1].palette == 1000 && keys[1].palette2 == 1001 &&
          keys[1].mix == 500 && keys[1].time == 10000, "blend key");
    Check(keys[2].palette == 1002 && keys[2].time == 20000, "third key");

    std::size_t prev = 99, next = 99;
    Check(BracketColorKeys(keys, 5000, prev, next), "bracket succeeds");
    Check(prev == 0 && next == 1, "inside the first span");
    BracketColorKeys(keys, 0, prev, next);
    Check(prev == 0 && next == 0, "at the first key both collapse onto it");
    BracketColorKeys(keys, 999999, prev, next);
    Check(prev == 2 && next == 2, "past the last key both collapse onto it");
    BracketColorKeys(keys, 10000, prev, next);
    Check(prev == 0 && next == 1, "a key's own time is still the upper edge");

    const std::vector<ColorKey> none;
    Check(!BracketColorKeys(none, 0, prev, next), "an empty list has no bracket");
}

// seg22:0A10 with the element load at seg22:0D12.
static void TestCycleEvents() {
    const std::uint8_t rec[] = {
        2, 0,
        0xE8, 0x03, 0x00, 0x00, 0x00, 0x00,
        0xE9, 0x03, 0x18, 0x60, 0x00, 0x00,
    };
    const auto ev = ParseCycleEvents(rec, sizeof rec);
    Check(ev.size() == 2, "two cycle events parsed");
    Check(ev[0].set == 1000 && ev[0].time == 0, "first event");
    Check(ev[1].set == 1001 && ev[1].time == 24600, "second event");
    Check(CycleSetAt(ev, 0) == 1000, "set at the first event's own time");
    Check(CycleSetAt(ev, 24599) == 1000, "set just before the second");
    Check(CycleSetAt(ev, 24600) == 1001, "set at the second event's own time");

    const std::vector<CycleEvent> none;
    Check(CycleSetAt(none, 0) == 0xFFFF, "no events means no set");
}

static void TestLiveCount() {
    const std::int32_t before = cObject::LiveCount();
    {
        cPoint a, b;
        (void)a; (void)b;
        Check(cObject::LiveCount() == before + 2, "live object counter increments");
    }
    Check(cObject::LiveCount() == before, "live object counter decrements");
}

// Every class the binary declares must exist as a C++ type, and every layout
// struct must match the size in its __tpdsc__ record. The size assertions live
// in layout.hpp and fire at compile time; this checks the count and spot-checks
// that the two headers agree.
static void TestClassCoverage() {
    Check(binary::kClassCount == kAllClassCount,
          "classmap and engine agree on the class count");
    Check(kAllClassCount == 59, "all 59 classes declared");

    std::size_t named = 0;
    for (const auto& c : binary::kClasses) {
        for (const char* n : kAllClasses)
            if (std::strcmp(n, c.name) == 0) { ++named; break; }
    }
    Check(named == binary::kClassCount, "every recovered class has a C++ type");

    Check(sizeof(layout::cMonth) == 116, "cMonth layout matches the binary");
    Check(sizeof(layout::cJan) == 156, "cJan layout matches the binary");
    Check(sizeof(layout::cWinAnimColors) == 1032, "cWinAnimColors layout matches");
    Check(cMonth::kBinarySize == sizeof(layout::cMonth),
          "engine and layout agree on cMonth");
    Check(cFerrari::kSlots == 10, "cFerrari has ten virtual slots");
    Check(cMonth::kSlots == 11, "cMonth has eleven virtual slots");
}

static void DumpClassTable() {
    std::printf("\n%zu classes recovered from LVNGWRLD.SCR\n", binary::kClassCount);
    std::printf("%-18s %-18s %6s %8s %6s\n", "class", "base", "size", "vtable", "slots");
    for (const auto& c : binary::kClasses) {
        std::printf("%-18s %-18s %6u   0x%04X %6u\n", c.name, c.base ? c.base : "-",
                    c.size, c.vtable, c.slots);
    }
}

// Run only when an .ART is named on the command line. The format claims above
// are about a file, so they are checked against one: that section 3 is consumed
// to the byte by the reader at seg18:1673, that every id it names resolves, and
// that the cycling schedule resolves the same way.
// Section 9's three forms: an instant, a spaced or unspaced range, and the one
// entry that gives a length in parentheses instead of an end.
static void TestAlmanac() {
    const char text[] =
        "October Time Travel Tips:\r\r"
        "October 1, 2:50am-3:20am\rGhosts May Happen\r\r"
        "October 31, 7:59pm - 8:20pm\rIt's Halloween!\r\r"
        "October 31, 8am\rFall in Bloom\r";
    const auto oct = ParseAlmanac(reinterpret_cast<const std::uint8_t*>(text),
                                  sizeof(text) - 1, 10);
    Check(oct.size() == 3, "the heading is not read as a moment");
    if (oct.size() != 3) return;
    Check(oct[0].start == 2 * 3600 + 50 * 60 && oct[0].end == 3 * 3600 + 20 * 60,
          "an unspaced range parses both ends");
    Check(oct[1].start == 30u * 86400 + 19 * 3600 + 59 * 60 &&
              oct[1].Length() == 21 * 60,
          "a spaced pm range lands on the right day");
    Check(oct[2].Length() == 0, "a single time is an instant");
    Check(oct[1].title == "It's Halloween!", "the title is the following line");

    const char may[] = "May 16, 10pm (13 min.)\rNight Watchman Makes His Rounds\r";
    const auto m = ParseAlmanac(reinterpret_cast<const std::uint8_t*>(may),
                                sizeof(may) - 1, 5);
    Check(m.size() == 1 && m[0].Length() == 13 * 60,
          "a parenthesised length is an end time");
}

static void TestAgainstArt(const char* path) {
    cFile file;
    file.Init();
    file.SetName(path);
    cArtFile art;
    art.Init();
    try {
        file.Open();
        art.Open(&file);
    } catch (const Error& e) {
        std::printf("FAIL  cannot open %s: %s\n", path, e.what());
        ++g_fail;
        return;
    }

    int months = 0;
    std::size_t almanac = 0;
    for (int m = 1; m <= 12; ++m) {
        const std::uint16_t id = static_cast<std::uint16_t>(m * 1000);
        const ArtRecord* rec = art.Find(3, id);
        if (!rec) continue;
        ++months;
        const auto blob = art.Load(*rec);
        const auto keys = ParseColorKeys(blob.data(), blob.size());

        std::size_t bytes = 2;
        bool resolved = true;
        for (const ColorKey& k : keys) {
            bytes += k.palette2 ? 10 : 6;
            if (!art.Find(1, k.palette)) resolved = false;
            if (k.palette2 && !art.Find(1, k.palette2)) resolved = false;
        }
        Check(bytes == blob.size(), "section 3 record consumed to the byte");
        Check(resolved, "every section 3 palette id resolves in section 1");

        // Every kind the month's events use is handled by that month's vf8, and
        // every arm of that vf8 is reached by some event. Neither direction has
        // an exception in any of the twelve, which is the check that the switch
        // extraction in tools/kinds.py is exact rather than plausible.
        if (const ArtRecord* erec = art.Find(6, id)) {
            const auto eb = art.Load(*erec);
            const auto evs = ParseEvents(eb.data(), eb.size());
            const binary::MonthKinds& mk = binary::kMonthKinds[m - 1];
            bool handled = true, reached = mk.count > 0;
            for (const ArtEvent& e : evs) {
                bool hit = false;
                for (std::size_t k = 0; k < mk.count; ++k)
                    if (mk.kinds[k].kind == e.kind) { hit = true; break; }
                if (!hit) handled = false;
            }
            for (std::size_t k = 0; k < mk.count; ++k) {
                bool hit = false;
                for (const ArtEvent& e : evs)
                    if (e.kind == mk.kinds[k].kind) { hit = true; break; }
                // December compiles a kind 37 arm that builds a cMoon and no
                // December event ever uses it; January and October are the only
                // months whose data carries kind 37. The arm is real code in
                // the binary, so the exception is named rather than smoothed
                // over.
                if (!hit && !(m == 12 && mk.kinds[k].kind == 37)) reached = false;
            }
            Check(handled, "every event kind has a vf8 arm");
            Check(reached, "every vf8 arm but December's unused moon is reached");

            // Events are stored in time order, so cMonth::PumpEvents can stop
            // at the first one that has not started.
            bool ordered = true;
            for (std::size_t i = 1; i < evs.size(); ++i)
                if (evs[i].time < evs[i - 1].time) ordered = false;
            Check(ordered, "section 6 events are in time order");
        }

        if (const ArtRecord* crec = art.Find(7, id)) {
            const auto cb = art.Load(*crec);
            const auto ev = ParseCycleEvents(cb.data(), cb.size());
            Check(2 + ev.size() * CycleEvent::kRecordSize == cb.size(),
                  "section 7 record consumed to the byte");
            bool sets = true;
            for (const CycleEvent& e : ev)
                if (!art.Find(2, e.set)) sets = false;
            Check(sets, "every section 7 set id resolves in section 2");
        }

        if (const ArtRecord* arec = art.Find(9, AlmanacTextId(m))) {
            const auto ab = art.Load(*arec);
            const auto tips = ParseAlmanac(ab.data(), ab.size(), m);
            Check(!tips.empty(), "every month's section 9 names a moment");
            bool sane = true;
            for (const AlmanacMoment& t : tips) {
                if (t.title.empty() || t.end < t.start) sane = false;
                if (t.start >= 31u * 86400u) sane = false;
            }
            Check(sane, "almanac moments are titled and land inside the month");
            almanac += tips.size();
        }
    }
    Check(months == 12, "twelve months carry a palette timeline");
    // The count tools/almanac.py reads out of the same records.
    Check(almanac == 45, "section 9 names forty-five moments across the year");
}

int main(int argc, char** argv) {
    TestRect();
    TestRgn();
    TestHandleReallocQuirk();
    TestHandleStream();
    TestList();
    TestRotateBand();
    TestCycleAdvance();
    TestProgress();
    TestBlendEntry();
    TestColorKeys();
    TestCycleEvents();
    TestLiveCount();
    TestClassCoverage();
    TestAlmanac();
    if (argc > 1) TestAgainstArt(argv[1]);

    if (g_fail == 0) std::printf("all checks passed\n");
    DumpClassTable();
    return g_fail ? 1 : 0;
}
