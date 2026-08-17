#include "lw/scene.hpp"

#include "lw/kinds.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <map>

namespace lw {

const std::vector<PaletteEntry>* Scene::PaletteFor(std::uint16_t id) {
    for (auto& e : palCache_)
        if (e.first == id) return &e.second;
    const auto* r = art_->Find(1, id);
    if (!r) return nullptr;
    cColorTable t;
    t.Init();
    t.Construct();
    const auto b = art_->Load(*r);
    t.LoadRecord(b.data(), b.size());
    palCache_.emplace_back(id, t.Entries());
    return &palCache_.back().second;
}

int Scene::ImageFor(std::uint16_t id) {
    for (std::size_t i = 0; i < imageIds_.size(); ++i)
        if (imageIds_[i] == id) return static_cast<int>(i);
    const auto* r = art_->Find(0, id);
    if (!r) return -1;
    cImage im;
    im.Init();
    const auto b = art_->Load(*r);
    if (!im.LoadRecord(b.data(), b.size())) return -1;
    images_.push_back(std::move(im));
    imageIds_.push_back(id);
    return static_cast<int>(images_.size() - 1);
}

bool Scene::PointFor(std::uint16_t id, std::int16_t& x, std::int16_t& y) {
    const auto* r = art_->Find(8, id);
    if (!r) return false;
    const auto b = art_->Load(*r);
    if (b.size() < 4) return false;
    x = static_cast<std::int16_t>(b[0] | (b[1] << 8));
    y = static_cast<std::int16_t>(b[2] | (b[3] << 8));
    return true;
}

// A 1bpp full-scene stencil, the shape cMonth+0x44 always holds a mask in.
cImage Scene::StencilFor(std::uint16_t id) {
    cImage m;
    m.Init();
    const auto* rec = art_->Find(0, id);
    if (!rec) return m;
    const auto b = art_->Load(*rec);
    if (m.LoadRecord(b.data(), b.size()) && m.Depth() == 1 &&
        m.Width() == base_.Width() && m.Height() == base_.Height())
        return m;
    cImage empty;
    empty.Init();
    return empty;
}

std::vector<std::pair<std::int16_t, std::int16_t>> Scene::PathFor(std::uint16_t id) {
    std::vector<std::pair<std::int16_t, std::int16_t>> out;
    const auto* r = art_->Find(4, id);
    if (!r) return out;
    const auto b = art_->Load(*r);
    if (b.size() < 2) return out;
    const std::size_t n = static_cast<std::size_t>(b[0] | (b[1] << 8));
    for (std::size_t i = 0; i < n && 2 + i * 4 + 4 <= b.size(); ++i) {
        const std::size_t o = 2 + i * 4;
        out.emplace_back(static_cast<std::int16_t>(b[o] | (b[o + 1] << 8)),
                         static_cast<std::int16_t>(b[o + 2] | (b[o + 3] << 8)));
    }
    return out;
}

// cTOver::Load at seg22:0294 places by one of three modes, and the mode is a
// literal in the month's vf8 arm that tools/kinds.py extracts:
//
//   1  section 8 point at the id Load was given, offset
//   2  section 8 point at the event's param, offset
//   3  a random point of the section 4 list at the event's param, centred
//
// Twenty of the twenty-two cTOver-family arms pass mode 1; April's kind 2
// passes 2 and March's kind 42, the only cTMOver, passes 3. Every arm in every
// month resolves to a class with a rule of its own below, so the tail of Place is
// not reached: instrumenting it over artcover's whole sweep produces no hits.
// The nth argument of an arm's constructing call, when it is a literal.
// tools/kinds.py lifts these straight out of the month's vf8, so a constant
// here comes from the binary, not from a reader's notes.
// The nth argument counts commas, not numbers. Count numbers and
// `cTDiss::Spawn(ev+0x0E, now, 5, 3)` reads as if its first argument were 5.
// That is the ramp length in minutes, so every full-scene weather sheet asks for
// bitmap 5, finds no image, and never draws.
static int KindArg(const char* args, int n) {
    if (!args) return -1;
    const char* p = args;
    for (; n > 0 && *p; ++p)
        if (*p == ',') --n;
    while (*p == ' ') ++p;
    if (*p < '0' || *p > '9') return -1;          // ev+0x0E, now, a local
    int value = 0;
    for (; *p >= '0' && *p <= '9'; ++p) value = value * 10 + (*p - '0');
    return (*p == '\0' || *p == ',') ? value : -1;
}

// The band offset each firework lights at, from the twelve-way compare chain
// in cFirewrk::Load (seg10:136E). It stores the offset at +0x2E and
// cFirewrk::Step (seg10:1454) compares the band's rotation against it where
// cCycOver::Step compares against zero. The sprites of one burst therefore come
// up in this order, never together. Every other class in the family keeps the
// base class's zero.
static int FireworkTrigger(std::uint16_t obj) {
    switch (obj) {
        case 7100: case 7107: return 23;
        case 7101:            return 20;
        case 7102: case 7110: return 29;
        case 7103:            return 1;
        case 7104:            return 2;
        case 7105: case 7111: return 12;
        case 7106:            return 15;
        case 7108:            return 5;
        default:              return 0;   // 7109 and anything unlisted
    }
}

// cFairy::Load (seg9:0028) is a four-way jump table on the object's phase at
// +0x46, one step per call, with the table at cs:0x3D8 naming 0x004D, 0x02A3,
// 0x02CE and 0x0343. Phase 0 is the one that matters here: it switches on the
// spawning event's object and loads a stage stencil into the month's +0x44.
// Which family it picks comes from the mode cFairy::Spawn was given, 5 for June
// and 7 for April. Object 308 in April instead clears the object's +0x3E so
// nothing is masked at all, and 309 and 310 set +0x48 and animate.
static std::uint16_t FairyStencil(std::uint16_t obj, int mode) {
    const bool june = mode == 5;
    switch (obj) {
        case 300: return june ? 6100 : 4100;
        case 301: case 302: return june ? 6101 : 4101;
        case 303: return june ? 6102 : 4102;
        case 304: return june ? 6103 : 4103;
        case 305: return june ? 6104 : 4104;
        case 306: return june ? 6105 : 4105;
        case 307: return june ? 6105 : 4106;
        case 308: return june ? 6105 : 0;
        default:  return 0;                        // 309 and 310 animate
    }
}

// The moving half of the same thing. cFairy::Move (seg9:03E0) quantises a stage
// index off the event's progress, `p * mode / 1001`, and each new stage loads
// another backdrop into the month's +0x44: forward for object 309 and backward
// for 310. So the lights come up a region at a time over the event, never in one
// step, and staging that is the mechanism these two objects exist for.
//
// The ends differ by month, and the mode selects the arm, not the direction:
// April's last forward stage and its first backward stage clear +0x3E instead
// (seg9:05E0), so nothing is masked; June, whose mode is 5, takes the normal
// arm at both ends. Returns 0 for the unmasked case.
static std::uint16_t FairyStageStencil(std::uint16_t obj, int mode, int stage) {
    const bool june = mode == 5;
    if (obj == Scene::kFairyForward) {
        if (stage == mode - 1 && !june) return 0;
        return static_cast<std::uint16_t>((june ? 6100 : 4100) + stage);
    }
    if (stage == 0 && !june) return 0;
    return static_cast<std::uint16_t>((june ? 6104 : 4106) - stage);
}

// cFairy::Load phase 3 (seg9:0343) records the ramp in engine ticks: it stores
// 60 * (event.time - now) and adds 60 * event.arg for the far end, and
// cFairy::Move measures against EngineTick, which runs at 62.5 a second and not
// 60. So the ramp finishes at 0.96 of the event's span and holds there. The
// 60 is the author's round number, not a derived one.
static constexpr std::uint64_t kFairyRampMsPerSecond = 960;

static std::uint64_t FairyRampMs(int perMille, std::uint32_t span) {
    return static_cast<std::uint64_t>(perMille) * kFairyRampMsPerSecond * span / 1000;
}

static int FairyProgress(std::uint64_t ms, std::uint64_t fireMs, std::uint32_t span) {
    if (span == 0 || ms <= fireMs) return 0;
    const std::uint64_t whole = kFairyRampMsPerSecond * span;
    const std::uint64_t elapsed = ms - fireMs;
    return elapsed >= whole ? 1000 : static_cast<int>(elapsed * 1000 / whole);
}

void Scene::Place(Overlay& o, const ArtEvent& e, int month) {
    const binary::MonthKinds& mk = binary::kMonthKinds[month - 1];
    int mode = 0;
    const char* effect = "";
    const char* args = nullptr;
    const char* placedBy = "";
    for (std::size_t i = 0; i < mk.count; ++i)
        if (mk.kinds[i].kind == e.kind) {
            mode = mk.kinds[i].mode;
            effect = mk.kinds[i].effect;
            args = mk.kinds[i].args;
            placedBy = mk.kinds[i].placedBy;
            o.slot = mk.kinds[i].slot;
            o.isList = mk.kinds[i].isList != 0;
            break;
        }

    // cTOver::Load(id, mode) at seg22:0294 takes the bitmap from `id` through
    // cArtFile::LoadImage and, for mode 1, the section 8 point from that same
    // `id`. Nine of the arms pass it as a literal, not the event's obj,
    // and every event reaching one of those arms carries obj 0xFFFF, so
    // resolving the bitmap from the event drops all of them. February's aurora
    // is kinds 32 and 43, bitmaps 2010 and 2015. The same shape covers January's
    // 1021, May's 5048 and 5049, September's 9062, November's 11003 and
    // December's 12090 and 12091.
    std::uint16_t placeId = e.obj;
    if (std::strcmp(placedBy, "imm") == 0) {
        const int literal = KindArg(args, 0);
        if (literal >= 0) {
            placeId = static_cast<std::uint16_t>(literal);
            o.image = ImageFor(placeId);
        }
    }

    // cTMOver::Load (seg21:1BE7) is cTOver::Load followed by BuildMask, and
    // cTMOver::Draw combines that mask with the month's stencil at +0x44
    // before blitting (seg21:1C9B). Plain cTOver::Draw takes no stencil at all.
    if (std::strcmp(effect, "cTMOver") == 0) o.sky = true;

    // cCloud::Load (seg7:04C4) does not look the param up anywhere: it calls
    // cPoint::Set(pt, 0, event->param) and centres its rectangle on that, so
    // the param is the y. It then shifts the rectangle left by the cloud's width
    // and records the sweep as width(cloud) + width(scene), edge to edge.
    // cCloud::Move (seg7:0711) walks it:
    //
    //     x = startX + travel * Progress(event.time, now, expiry) / 1000
    //
    // These are the assets the old "wider than the scene" rule dropped, and
    // that rule existed only because they were being point-placed.
    if (std::strcmp(effect, "cCloud") == 0) {
        o.scrolls = true;
        o.sky = true;
        const int h = o.image >= 0 ? images_[o.image].Height() : 0;
        o.y = static_cast<std::int16_t>(static_cast<int>(e.param) - h / 2);
        o.x = 0;
        o.placed = true;
        return;
    }

    // cStars::Load (seg20:0776) takes the star bitmap as a literal from the
    // month's arm, not from the event: 154 for the kind 5 arms and 158
    // for the kind 31 ones. It allocates a scratch the size of the month's
    // backdrop, then offsets the source rectangle into the star bitmap by
    //
    //     dx = SceneDayOfMonth * 295 / 31    dy = SceneMonth * 26 / 12
    //
    // through cRect::Offset (seg18:1BF8). The constellations therefore drift
    // across a month and down across a year. Composing the window at the origin
    // is the same as drawing the star bitmap at (-dx, -dy) and clipping.
    if (std::strcmp(effect, "cStars") == 0) {
        o.stars = true;
        o.sky = true;
        const int id = KindArg(args, 0);
        o.image = id >= 0 ? ImageFor(static_cast<std::uint16_t>(id)) : -1;
        o.placed = o.image >= 0;
        return;
    }

    // cSStar ignores section 8 entirely. cArtFile::LoadRandomPoint (seg24:0989)
    // opens the section 4 record named by the arm's third argument, reads the
    // count and picks a point with RandomBelow (seg5:1AE0).
    //
    // The sequence is fixed and known. RandomBelowImpl is `rand() * n / 0x8000`,
    // and rtl_rand (seg1:1197) is the Borland LCG: `seed = seed * 0x015A4E35 + 1`
    // returning `(seed >> 16) & 0x7FFF`. The seed at DS:0x8DD0 is 1 in the image
    // and srand is never called.
    //
    // The position in that sequence is another matter. Every draw of every cSStar
    // consumes one value, so the index at a given moment is a function of how
    // many objects have drawn since the scene opened, which is the frame loop
    // this file does not run. Composing at an arbitrary t means picking up the
    // sequence at an unknown offset, so this takes one point per event from a
    // fixed mix instead: the distribution is the list's, the sequence is not the
    // engine's.
    // cSStar::Spawn (seg20:027B) is Spawn(base, frames, list, key). The sprite ids
    // run base to base + frames - 1, and `frames` is the month's argument.
    // A fixed window names records that mostly do not exist: February authors
    // 2150 to 2155, so a window of base + 6 to base + 10 asks for 2156 to 2160
    // and draws no twinkles at all.
    //
    // cSStar::Load (seg20:02FB) picks the point with LoadRandomPoint from the
    // list, every time it runs, and cSStar::Step (seg20:05B0) runs it again on
    // each completed revolution of the band: the sprite steps to the next id at
    // a new random point. An event with a positive arg plays the ramp end to end
    // that way and Spawn records the expiry at +0x36; one with no arg shows a
    // single random frame, chosen by RandomBelow(frames), for one revolution.
    //
    // Both draws come out of the run's shared sequence, so DrawRandomPoints
    // fills them at seek time, not here.
    if (std::strcmp(effect, "cSStar") == 0) {
        const int base = KindArg(args, 0);
        const int count = KindArg(args, 1);
        for (int f = 0; base >= 0 && f < count; ++f) {
            const int img = ImageFor(static_cast<std::uint16_t>(base + f));
            if (img >= 0) o.frames.push_back(img);
        }
        if (o.frames.empty()) return;
        o.image = o.frames.front();
        o.sstar = true;
        o.sky = true;                              // cCycOver::Draw, see below
        o.bandKey = KindArg(args, 3);
        const int list = KindArg(args, 2);
        if (list >= 0) o.path = PathFor(static_cast<std::uint16_t>(list));
        if (o.path.empty()) return;
        // Load divides the event's span by one less than the frame count
        // and steps a next-frame time by it, so the ramp is spread across the
        // event end to end, so it never runs off consecutive revolutions.
        const std::uint32_t span = o.Span();
        if (span > 0 && o.frames.size() > 1)
            o.sstarStep = span / static_cast<std::uint32_t>(o.frames.size() - 1);
        o.placed = true;
        return;
    }

    // cTDiss::Spawn(id, now, minutes, mode) carries a placement mode of its own as
    // its fourth argument, on a different numbering from cTOver::Load's:
    //
    //   1  section 8 point at the id the arm passes
    //   2  section 4 point list at the event's param
    //   3  the origin, (0,0)
    //
    // Mode 3 places a whole-scene weather overlay, and twenty of the twenty-five
    // cTDiss arms in kinds.hpp pass it; the other five pass 1. January's kind 9
    // is a 345x454 snow sheet at (0,0). Without a rule for cTDiss the snow and
    // rain moments render as bare backdrops.
    //
    // The dissolve those names imply never runs. cTDiss::Spawn computes the
    // ramp bounds from `minutes` and then overwrites both with the event's time
    // and expiry four instructions later, to the same ES:BX, so the phase is 3
    // for its whole life and cTDiss::Step returns at its first line, so drawing
    // it opaque throughout matches the binary.
    if (std::strcmp(effect, "cTDiss") == 0) {
        // A literal id names the sheet; otherwise the arm passes the event's
        // own obj, which is already loaded.
        const int id = KindArg(args, 0);
        if (id >= 0) o.image = ImageFor(static_cast<std::uint16_t>(id));
        switch (KindArg(args, 3)) {
            case 1:
                o.placed = PointFor(id >= 0 ? static_cast<std::uint16_t>(id) : e.obj,
                                    o.x, o.y);
                break;
            case 2:
                if (e.param != ArtEvent::kNone) o.path = PathFor(e.param);
                if (!o.path.empty()) {
                    o.x = o.path.front().first;
                    o.y = o.path.front().second;
                    o.placed = true;
                }
                break;
            default:
                o.x = 0;
                o.y = 0;
                o.placed = true;
                break;
        }
        return;
    }

    // Kind 37 and 38 are cMoon and are drawn from moons_, which walks the
    // month's section 4 arc. Letting them through here as well drew each moon a
    // second time at whatever the fallback placement happened to find, which is
    // what put January's 157x157 glow halo in the middle of the frame while the
    // real moon travelled its arc.
    if (std::strcmp(effect, "cMoon") == 0) return;

    // cFirewrk takes its band key from the event's param and cCycNM from a
    // literal; both place from a section 8 point like the rest of the family.
    //
    // They differ in whether the month's stencil applies, and that is decided by
    // which Draw they inherit. cCycOver::Draw (seg7:13A8) is three blits:
    //
    //   BlitClipped (this->+0x28, scene->+0x48, imageRect, this->rect, 0)
    //   BlitBackdrop(scene->+0x44, scene->+0x48, this->rect, this->rect)
    //   BlitMasked  (this->+0x14, scene->+0x16, scene->+0x48, imageRect, rect, rect)
    //
    // which is the same three calls with the same operands as cTMOver::Draw
    // (seg21:1C60), only reading the mask from +0x28 instead of +0x1C and the
    // rect from +0x20 instead of +0x18. cTMOver is already drawn sky-clipped
    // here and looks right, so the family that inherits this Draw is too. Both
    // have a mask to combine: cCycOver::Build fills +0x28 through BuildMask at
    // seg7:10CB, and cSStar::Load does a separate one at seg20:0442.
    //
    // cCycNM is the exception and the one that made this look ambiguous. It
    // overrides Draw (seg7:0D14) with a single DrawMasked and no stencil at all,
    // so October's ghosts cross the tower unclipped.
    if (std::strcmp(effect, "cFirewrk") == 0) {
        o.bandKey = static_cast<int>(e.param);
        o.trigger = FireworkTrigger(e.obj);
        o.sky = true;
    } else if (std::strcmp(effect, "cCycNM") == 0)
        o.bandKey = KindArg(args, 2);

    // Modes 1 and 2 finish with cRect::Offset, which makes the point the
    // sprite's top left. Mode 3 finishes with cRect::CentreOnPoint and takes it
    // from cArtFile::LoadRandomPointInto: the sprite lands on one point of the
    // list and stays there. It does not walk. March's kind 42 is the only arm
    // that passes 3.
    if (mode == 1) {
        o.placed = PointFor(placeId, o.x, o.y);
        return;
    }
    if (mode == 2) {
        o.placed = e.param != ArtEvent::kNone && PointFor(e.param, o.x, o.y);
        return;
    }
    // Mode 3 is cArtFile::LoadRandomPointInto (seg24:1543), one RandomBelow over
    // the list. The point is not known until the effect spawns, because it comes
    // out of a sequence shared with every other draw in the run, so the list is
    // kept and DrawRandomPoints resolves it.
    if (mode == 3) {
        if (e.param != ArtEvent::kNone) o.path = PathFor(e.param);
        if (!o.path.empty()) {
            o.randomPoint = true;
            o.placed = true;
        }
        return;
    }
    // Which field carries the point list is per class, not per month, and the
    // two classes disagree. cFireFly::Load (seg10:0E68) reads event+0x0E, the
    // obj; cMovImag::Load (seg16:1236) and cFairy read event+0x10, the param.
    // Every kind 1 event in April, May, June and September has param 0xFFFF and
    // an obj that resolves in section 4 and not in section 0, which is the
    // cross-check.
    if (std::strcmp(effect, "cFireFly") == 0) {
        // cFireFly::Load(colour, width, height, ticks). The colour goes to +0x28
        // and is handed to FillImageRect, which never reads it: seg3:0000 uses
        // only the surface and the rect, filling with a fixed
        // CreateSolidBrush(0x00FF0000), a pure blue COLORREF. So the four
        // authored values -- 136, 152, 190 and 232 -- are dead. This file read
        // them for one pass because they look like the colours an artist
        // would have chosen.
        //
        // Where a pure-blue brush lands is not left to chance either. Index 241
        // is (0,0,212) in all 742 palettes in the file and index 240 is
        // (70,0,165) in all of them, where index 200 takes 200 different values:
        // the top of the palette is a fixed block, and 241 is the slot a
        // hard-coded RGB(0,0,255) matches. Compose matches on the colour instead
        // of naming 241, because matching is what seg3:0000 does.
        o.path = PathFor(e.obj);
        o.fireFly = true;
        const int fw = KindArg(args, 1), fh = KindArg(args, 2);
        if (fw > 0) o.fireFlyW = fw;
        if (fh > 0) o.fireFlyH = fh;
        const int ticks = KindArg(args, 3);
        if (ticks > 0) o.fireFlyTicks = ticks;
    } else if (std::strcmp(effect, "cFairy") == 0 ||
               std::strcmp(effect, "cMovImag") == 0) {
        if (e.param != ArtEvent::kNone) o.path = PathFor(e.param);
        o.walksList = true;
        // cMovImag::Draw (seg16:15BA) folds the month's +0x44 into the scratch
        // mask before blitting whenever the object's +0x3E is set, and cFairy
        // only clears it for April's object 308. So the fairy's glow is cut to
        // whichever stage stencil is currently loaded, which is the
        // mechanism of the lights coming up a region at a time.
        if (std::strcmp(effect, "cFairy") == 0) {
            o.sky = true;
            o.fairy = true;
        }
        // cFairy::Move (seg9:03E0) animates only for obj 309 and 310, which set
        // the flag at +0x48. The frame is p * 9 / 1001 over section 0 ids 300
        // to 308, forward for 309 and backward for 310.
        if (std::strcmp(effect, "cFairy") == 0 &&
            (e.obj == kFairyForward || e.obj == kFairyBackward)) {
            for (int i = 0; i < kFairyFrames; ++i) {
                const int f = e.obj == kFairyForward ? i : kFairyFrames - 1 - i;
                const int img = ImageFor(static_cast<std::uint16_t>(kFairyFirst + f));
                if (img >= 0) o.frames.push_back(img);
            }
        }
    } else if (PointFor(e.obj, o.x, o.y)) {
        // cCycOver::Build (seg7:105F) sets the rectangle to the bitmap's
        // bounds and then *centres* it on the section 8 point, through
        // cRect::CentreOnPoint (seg25:0023). cCycNM is the one subclass that
        // translates by the point instead, with cRect::Offset.
        //
        // July's kind 28 arm passes the event's obj twice, once as the bitmap
        // id and once as the point id: all 278 of July's kind 28 objs resolve
        // in section 8 and in section 0. cSStar does not come through here at
        // all -- none of July's 243 kind 19 objs resolve in either section,
        // because cSStar ignores the section 8 path and picks a random point
        // from a section 4 list whose id is an arm literal (seg24:0989). That
        // literal is the arm's third argument and KindArg lifts it.
        if (o.image >= 0 && std::strcmp(effect, "cFirewrk") == 0) {
            o.x = static_cast<std::int16_t>(o.x - images_[o.image].Width() / 2);
            o.y = static_cast<std::int16_t>(o.y - images_[o.image].Height() / 2);
        }
        o.placed = true;
        return;
    } else {
        o.path = PathFor(e.obj);
        if (o.path.empty() && e.param != ArtEvent::kNone) o.path = PathFor(e.param);
    }

    if (!o.path.empty()) {
        o.x = o.path.front().first;
        o.y = o.path.front().second;
        o.placed = true;
    }
}

bool Scene::Load(cArtFile& art, int month) {
    art_ = &art;
    month_ = month;
    const std::uint16_t id = static_cast<std::uint16_t>(month * 1000);

    const auto* brec = art.Find(0, id);
    if (!brec) return false;
    base_.Init();
    const auto bb = art.Load(*brec);
    if (!base_.LoadRecord(bb.data(), bb.size())) return false;

    // cJan::vf7 at seg11:0437: cArtFile::LoadColorList(artfile, month*1000,
    // this->+0x2C) for the palette timeline, then LoadCycleEvents into +0x3C.
    const auto* trec = art.Find(3, id);
    if (!trec) return false;
    const auto tb = art.Load(*trec);
    keys_ = ParseColorKeys(tb.data(), tb.size());
    if (keys_.empty()) return false;
    span_ = keys_.back().time;

    if (const auto* crec = art.Find(7, id)) {
        const auto cb = art.Load(*crec);
        cycleEvents_ = ParseCycleEvents(cb.data(), cb.size());
    }

    // cMonth+0x44. cStars (seg20:0AB2), cCloud (seg7:090A), cMoon (seg16:0AE6),
    // cTMOver (seg21:1C9B) and cMovImag (seg16:15BA) all reach back through
    // cGraphic+0x08 and combine it into the month's scratch mask at +0x48
    // before blitting. Which id the month loads is not month*1000 + 2 for all
    // twelve: tools/kinds.py reads it out of each vf7, and June loads 6105,
    // one of cFairy's stage stencils, while April and May load nothing at
    // all and so mask nothing.
    // cMay::vf7 loads its stencil through a shared helper, not inline,
    // so the scan comes back empty for it; month*1000 + 2 is the convention and
    // 5002 is authored, where April's 4002 and June's 6002 are not. Falling
    // back on the record's existence covers May without inventing a mask for
    // the two months that genuinely have none.
    const std::uint16_t stencil = binary::kMonthKinds[month - 1].stencil;
    skyMask_ = StencilFor(stencil ? stencil : static_cast<std::uint16_t>(id + 2));

    if (const auto* erec = art.Find(6, id)) {
        const auto eb = art.Load(*erec);
        const auto evs = ParseEvents(eb.data(), eb.size());
        for (const auto& e : evs) {
            // cMonth::PumpEvents (seg15:198F) spawns an event only if its
            // expiry is still ahead (0x1A76) or it is instantaneous and the
            // pump reached it within twenty seconds (0x1A82). A negative arg
            // satisfies neither under any clock, so the event never reaches a
            // class at all.
            //
            // The negative records are the previous day's copy of a real event.
            // July's kind 28 splits 139 negative and 139 zero, pairing off
            // exactly: obj 7100 at t=331200 arg -82590 expires at 248610, and
            // the real one at t=335010 is 248610 plus a day. They are there
            // so a scene joined mid-timeline picks up whatever started
            // yesterday and is still running, which is the same comparison.
            //
            // Every other class is gated again by LiveAt at draw time, so this
            // only ever showed on the cCycOver family, which ignores the expiry
            // once it has spawned and so was never gated at all: July fired 82
            // phantom fireworks at once at 20:00 while the display it belongs
            // to is at 21:03.
            if (e.arg < 0) continue;
            Overlay o;
            o.fire = e.time;
            o.end = e.End();
            o.kind = e.kind;
            o.obj = e.obj;
            o.param = e.param;
            o.instant = (e.arg == 0);
            o.image = ImageFor(e.obj);
            Place(o, e, month);
            // A sprite ramp carries no single bitmap, so the gate cannot demand
            // one. cFairy's kind 3 events for objects 309 and 310 name no
            // section 0 record at all: the sprite comes from the ramp 300 to 308.
            // Demanding an image drops June's only fairy event, on the 27th, and
            // that moment renders as a bare backdrop.
            //
            // Nor can it demand a sprite that fits. Every arm places by a rule
            // read from its Load, and every blit clips, so a sheet wider than the
            // scene is authored, not a mistake. March's three widest line-storm
            // sheets are objects 248, 249 and 250, up to 640x126 against a
            // 345x454 scene. All three are cTMOver centred by cRect::CentreOnPoint
            // and meant to run off both edges.
            if (o.placed && (o.fireFly || o.image >= 0 || !o.frames.empty()))
                overlays_.push_back(o);
        }
        // The stencil cFairy leaves behind is the month's +0x44, and nothing puts
        // it back, so it persists until another fairy event replaces it. That
        // makes it a timeline, not a property of any one overlay.
        // Only April and June reach this at all.
        const binary::MonthKinds& mk = binary::kMonthKinds[month - 1];
        auto stencilSlot = [this](std::uint16_t id) {
            for (std::size_t k = 0; k < stencilCache_.size(); ++k)
                if (stencilCache_[k].first == id) return k;
            stencilCache_.emplace_back(id, id ? StencilFor(id) : cImage{});
            return stencilCache_.size() - 1;
        };
        for (std::size_t i = 0; i < mk.count; ++i) {
            if (std::strcmp(mk.kinds[i].effect, "cFairy") != 0) continue;
            const int mode = KindArg(mk.kinds[i].args, 1);
            if (mode <= 0) continue;
            for (const auto& e : evs) {
                if (e.kind != mk.kinds[i].kind || e.arg < 0) continue;
                const std::uint64_t fire = e.time * 1000ull;
                if (e.obj != kFairyForward && e.obj != kFairyBackward) {
                    // A static stage, loaded once by Load's phase 0. Id 0 is
                    // April's object 308, which clears the mask instead.
                    stencilTimeline_.emplace_back(fire,
                                                  stencilSlot(FairyStencil(e.obj, mode)));
                    continue;
                }
                // The animating pair walk `mode` stages across the event.
                // cFairy::Move quantises off the same per-mille progress the
                // sprite ramp uses, so stage k starts at ceil(k * 1001 / mode).
                for (int k = 0; k < mode; ++k) {
                    const int at = std::min(1000, (k * 1001 + mode - 1) / mode);
                    stencilTimeline_.emplace_back(
                        fire + FairyRampMs(at, e.arg),
                        stencilSlot(FairyStageStencil(e.obj, mode, k)));
                }
            }
        }
        std::stable_sort(stencilTimeline_.begin(), stencilTimeline_.end(),
                         [](const auto& a, const auto& b) { return a.first < b.first; });

        // Kind 37 and 38 spawn a cMoon in January, October and December; the
        // point list is the month's section 4 record at month*1000 + 200, which
        // is the id cJan::vf8 passes to cMoon::Load.
        {
            const auto path = PathFor(static_cast<std::uint16_t>(month * 1000 + 200));
            if (path.size() >= 2) {
                for (const auto& e : evs) {
                    if ((e.kind != 37 && e.kind != 38) || e.obj == ArtEvent::kNone)
                        continue;
                    if (e.End() <= static_cast<std::int32_t>(e.time)) continue;
                    MoonEffect m;
                    m.start = e.time;
                    m.end = static_cast<std::uint32_t>(e.End());
                    m.image = ImageFor(e.obj);
                    m.x0 = path[0].first;  m.y0 = path[0].second;
                    m.x1 = path[1].first;  m.y1 = path[1].second;
                    if (m.image >= 0) moons_.push_back(m);
                }
            }
        }
        // Left in file order, because that is the order cMonth::PumpEvents
        // (seg15:198F) walks: it takes one event per simulation frame and
        // stops at the first later than `now`. Section 6 is monotonic in file
        // order for all twelve months, so a sort could only reorder events that
        // share a time -- and it did, because std::sort is not stable. Those are
        // not rare: 6104 of August's 8432 events share a time with the one
        // before, and 1745 of July's. Whichever spawns last holds the month's
        // slot, so the file's order settles it.
    }

    for (cColorTable* t : {&pal_, &shown_, &tableA_, &tableB_}) {
        t->Init();
        t->SetCount(kPaletteSize);
        t->Allocate();
    }
    baseSurface_.assign(static_cast<std::size_t>(Width()) * Height(), 0);
    for (int y = 0; y < Height(); ++y)
        for (int x = 0; x < Width(); ++x)
            baseSurface_[static_cast<std::size_t>(y) * Width() + x] = base_.PixelAt(x, y);
    surface_ = baseSurface_;
    SeekTo(0);
    return true;
}

// cMonth::SeekTo (seg15:1C30). The engine runs it whenever the scene starts
// (cMonth::Start, seg15:0C17), the month changes, or the time is set (cFerrari at
// seg10:08D5 and seg10:0986). In order:
//
//   set = cCycleEventList::SetAt(schedule, now)
//   cArtFile::LoadCycleList(art, set, list)      // clear and reload, not Install
//   this->+0x40 = NextTimeAfter(schedule, now)
//   this->+0x68 = -1                             // drop the palette mix cache
//   ApplyTime(now)
//   vtable[+0x24]()                              // destroy every live effect
//   pending = 0x7FFFFFFF, pendingIndex = -1
//   for each event in order:
//       if (ev.time > now) { remember it, stop }
//       if (ev.time + ev.arg > now) SpawnEvent(ev) else skip
//
// The cycling half is the one that matters here, and it lives in
// CyclingTimeline. LoadCycleList is LoadFromStream: it clears the list and
// constructs every band of the set in force fresh, at offset zero. The event
// half is the gate in LiveSinceSeek.
// Composing at N times the scene size. The base bitmap is nearest-upscaled once
// and reused, because it never changes.
void Scene::SetSupersample(int n) {
    if (n < 1) n = 1;
    if (n == super_) return;
    super_ = n;
    const int w = Width(), h = Height();
    const int sw = w * super_, sh = h * super_;
    baseSuper_.assign(static_cast<std::size_t>(sw) * sh, 0);
    for (int y = 0; y < sh; ++y)
        for (int x = 0; x < sw; ++x)
            baseSuper_[static_cast<std::size_t>(y) * sw + x] =
                baseSurface_[static_cast<std::size_t>(y / super_) * w + x / super_];
    surface_.assign(static_cast<std::size_t>(sw) * sh, 0);
}

void Scene::SeekTo(std::uint32_t t) {
    seekTime_ = t;
    cycling_.Build(*art_, cycleEvents_, t, FrameOf(t * 1000ull),
                   FrameOf(span_ * 1000ull) + 1);
    lastMix_ = -1;
    DrawRandomPoints();
}

// Every value the run takes from the generator, in the order the engine takes
// them. See random.hpp for the three call sites; in the shipped data they reduce
// to cSStar and March's kind 42.
//
// The order is a property of when each Load runs:
//
//   the seek itself   walks the event list and re-spawns everything still
//                     inside its span, in list order (seg15:1D4C)
//   PumpEvents        takes one event per simulation frame from its cursor,
//                     still in list order (seg15:19EF)
//   cSStar::Step      re-Loads on each completed revolution of its band, then
//                     steps to the next sprite (seg20:0657), and the effect
//                     update runs after PumpEvents inside cMonth::vf4
//
// so sorting the sites by (frame, pump before update, event index) reproduces
// the sequence. The seed is reset here because a seek in this port models a
// freshly launched process. A clip is exactly that, and the reset makes scrubbing
// repeatable. A real process that seeks twice would carry the sequence over.
//
// One thing stays unpinned: which frame the pump reaches a backlogged event on,
// because that depends on the simulation/paint alternation. It only matters
// where two draws fall within a frame of each other, and it is the last thing
// the frame loop still owes.
void Scene::DrawRandomPoints() {
    rng_.Reset();
    const std::uint64_t seekFrame = FrameOf(seekTime_ * 1000ull);

    struct Site {
        std::uint64_t frame;
        int phase;                // 0 pump or seek re-spawn, 1 effect update
        std::size_t order;        // event index, which is file order
        std::size_t overlay;
        int sprite;               // which Load of this effect, -1 for a one-shot
    };
    std::vector<Site> sites;

    for (std::size_t i = 0; i < overlays_.size(); ++i) {
        Overlay& o = overlays_[i];
        o.points.clear();
        if (!o.randomPoint && !o.sstar) continue;
        if (o.path.empty()) continue;
        if (!LiveSinceSeek(o)) continue;
        const std::uint64_t spawn =
            std::max(seekFrame, FrameOf(o.fire * 1000ull));
        sites.push_back(Site{spawn, 0, i, i, o.sstar ? 0 : -1});
        if (!o.sstar || o.sstarStep == 0) continue;
        // One further Load per revolution, at the frame the next sprite comes
        // up. cSStar::Step advances the sprite and Loads in the same breath, so
        // the two share a site.
        for (std::size_t k = 1; k < o.frames.size(); ++k) {
            std::uint64_t on = 0, off = 0;
            const std::uint64_t at = FrameOf(
                (o.fire + static_cast<std::uint32_t>(k) * o.sstarStep) * 1000ull);
            if (!CycleWindow(o, std::max(at, spawn), 0, on, off)) break;
            sites.push_back(Site{on, 1, i, i, static_cast<int>(k)});
        }
    }

    std::sort(sites.begin(), sites.end(), [](const Site& a, const Site& b) {
        if (a.frame != b.frame) return a.frame < b.frame;
        if (a.phase != b.phase) return a.phase < b.phase;
        if (a.order != b.order) return a.order < b.order;
        return a.sprite < b.sprite;
    });

    for (const Site& s : sites) {
        Overlay& o = overlays_[s.overlay];
        // cSStar::Load takes the sprite from the generator first and only when
        // the object has no span (seg20:0407); with one it comes from the
        // counter at +0x32.
        if (o.sstar && s.sprite == 0 && o.sstarStep == 0)
            o.spriteChoice = rng_.Below(static_cast<int>(o.frames.size()));
        o.points.push_back(rng_.Below(static_cast<int>(o.path.size())));
    }

    // A one-shot lands its rect once, centred by cRect::CentreOnPoint.
    for (Overlay& o : overlays_) {
        if (!o.randomPoint || o.points.empty()) continue;
        const auto& pt = o.path[static_cast<std::size_t>(o.points.front())];
        o.x = pt.first;
        o.y = pt.second;
        if (o.image >= 0) {
            o.x = static_cast<std::int16_t>(o.x - images_[o.image].Width() / 2);
            o.y = static_cast<std::int16_t>(o.y - images_[o.image].Height() / 2);
        }
    }
}

// seg15:1D91, the re-spawn gate, which is `ev.time + ev.arg > now` and nothing
// else: no twenty-second catch-up arm, so an instantaneous event is never
// brought back by a seek. Events later than the seek reach the pump normally.
bool Scene::LiveSinceSeek(const Overlay& o) const {
    return o.fire > seekTime_ || o.end > static_cast<std::int32_t>(seekTime_);
}

int Scene::ActiveAt(std::uint32_t t) const {
    int n = 0;
    for (const auto& o : overlays_)
        if (o.LiveAt(t)) ++n;
    return n;
}

void Scene::DumpNear(std::uint32_t t, std::uint32_t window) const {
    std::fprintf(stderr, "  overlays near t=%u:\n", t);
    int shown = 0;
    for (const auto& o : overlays_) {
        if (o.fire + window < t || o.fire > t + window) continue;
        if (++shown > 12) break;
        std::fprintf(stderr,
                     "    fire=%u end=%d kind=%u obj=%u img=%d at (%d,%d) path=%zu%s\n",
                     o.fire, o.end, o.kind, o.obj, o.image, o.x, o.y,
                     o.path.size(), o.LiveAt(t) ? "  ACTIVE" : "");
    }
    if (!shown) std::fprintf(stderr, "    none\n");
}

// seg15:185E again, over milliseconds. The .ART authors its times in whole
// seconds, but the engine accepts a frame every 62ms, so the render clock has to
// be finer than the data it reads. Render on whole seconds and every effect is
// pinned to one engine frame per second however fast the clip plays, which shows
// a 60fps clip sixty copies of each second.
// The same walk at `unit` instead of per mille, for the supersampled path.
//
// Per mille is the engine's resolution, and it is coarser than a pixel for
// anything that crosses the frame: January's widest cloud travels 985 px over
// 1000 steps, putting one step at 0.98 px. Composing at N times the size then
// changes nothing by itself -- the position only moves when p does, and when it
// moves it still jumps most of a pixel. The addition has to compute progress N
// times finer as well. At unit == 1000 this is ProgressMs exactly.
static long ProgressFine(std::uint64_t a, std::uint64_t t, std::uint64_t b,
                         long unit) {
    if (t <= a || b <= a) return 0;
    if (t >= b) return unit;
    return static_cast<long>((t - a) * static_cast<std::uint64_t>(unit) / (b - a));
}

static int ProgressMs(std::uint64_t a, std::uint64_t t, std::uint64_t b) {
    if (t <= a || b <= a) return 0;
    if (t >= b) return 1000;
    return static_cast<int>((t - a) * 1000 / (b - a));
}

void Scene::Compose(std::uint64_t ms) {
    const std::uint32_t t = static_cast<std::uint32_t>(ms / 1000);
    const int n = super_;
    const int w = Width() * n, h = Height() * n;
    std::memcpy(surface_.data(), n == 1 ? baseSurface_.data() : baseSuper_.data(),
                surface_.size());
    if (!overlaysOn_) return;

    fireFlyIndex_ = 0;
    long best = -1;
    for (std::size_t i = 1; i < pal_.Entries().size(); ++i) {
        const auto& c = pal_[i];
        const long dr = c.r, dg = c.g, db = 255 - c.b;
        const long d = dr * dr + dg * dg + db * db;
        if (best < 0 || d < best) { best = d; fireFlyIndex_ = static_cast<std::uint8_t>(i); }
    }
    for (const auto& m : moons_) {
        if (t < m.start || t >= m.end) continue;
        // n times finer than per mille, which is the point: the arc
        // slides instead of stepping a whole pixel at a time.
        const long p = ProgressFine(m.start * 1000ull, ms, m.end * 1000ull, 1000L * n);
        const int mx = m.x0 * n + static_cast<int>((m.x1 - m.x0) * p / 1000);
        const int my = m.y0 * n + static_cast<int>((m.y1 - m.y0) * p / 1000);
        // The traversed point is the sprite's centre, not its corner:
        // cMoon's move builds a cPoint from the interpolated position and hands
        // it to cRect::CentreOnPoint (seg16:094D), as its Load does once at
        // seg16:0687. That matters most for the halo. January's kind 38 objects
        // are a 125x125 and a 157x157 gradient with a hole at the middle, where
        // the moon goes. Anchor by the corner and the halo lands most of a
        // sprite width from the disc it belongs to.
        images_[m.image].DrawOnto(surface_.data(), w, h,
                                  mx - images_[m.image].Width() * n / 2,
                                  my - images_[m.image].Height() * n / 2,
                                  Sky(true, ms), n);
    }
    // A month does not keep a list of everything that has ever fired. Each of
    // its vf8 arms parks the object it builds in one named cMonth field, and a
    // second event of that kind overwrites the field, so only the newest one
    // exists. tools/kinds.py lifts that field from the arm's closing store; the
    // kinds with no field are the ones the month holds in a cList instead, and
    // those really do accumulate. Jan and Feb keep only their clouds and one
    // cTOver kind that way, which is exactly what an earlier read of cJan::vf6
    // and cFeb::vf6 found independently.
    const binary::MonthKinds& mk = binary::kMonthKinds[month_ - 1];
    std::map<std::uint16_t, std::size_t> newest;
    for (std::size_t i = 0; i < overlays_.size(); ++i) {
        const Overlay& o = overlays_[i];
        if (!o.slot || o.isList) continue;
        if (!LiveSinceSeek(o)) continue;
        const bool live = o.bandKey >= 0 ? o.fire * 1000ull <= ms : o.LiveAt(t);
        if (!live) continue;
        auto it = newest.find(o.slot);
        if (it == newest.end() || overlays_[it->second].fire <= o.fire)
            newest[o.slot] = i;
    }

    // cXxx::vf6 is a flat hand-written sequence of null-checked draws, not a loop
    // over a container. The order it touches the month's slots is therefore the
    // z-order, last drawn on top, and tools/kinds.py lifts that sequence. Event
    // order is a different order, and one the engine never composites in.
    std::vector<std::size_t> painted;
    painted.reserve(overlays_.size());
    std::vector<bool> taken(overlays_.size(), false);
    for (std::size_t k = 0; k < mk.orderCount; ++k)
        for (std::size_t i = 0; i < overlays_.size(); ++i)
            if (overlays_[i].slot == mk.order[k]) {
                painted.push_back(i);
                taken[i] = true;
            }
    // vf6 does not touch every slot. The four months with fireflies keep them
    // in a cList that vf6 never draws, because cFireFly::Update (seg10:0FB0)
    // paints straight onto the month's surface itself: it restores the pixels
    // it saved at the previous point, saves the ones under the new point and
    // fills. They are the only leftovers, so painting them last is the same
    // composite the engine ends up with.
    for (std::size_t i = 0; i < overlays_.size(); ++i)
        if (!taken[i]) painted.push_back(i);

    drawn_.clear();
    for (std::size_t oi : painted) {
        const Overlay& o = overlays_[oi];
        if (o.slot && !o.isList) {
            auto it = newest.find(o.slot);
            if (it == newest.end() || it->second != oi) continue;
        }
        if (!LiveSinceSeek(o)) continue;
        // The cCycOver family ignores the expiry entirely and lives by its
        // band's rotation instead, so LiveAt does not apply to it.
        int cycleFrame = -1;
        int sstarFrame = -1;
        if (o.sstar) {
            if (!SStarVisible(o, sstarFrame)) continue;
        } else if (o.bandKey >= 0) {
            if (!CycleOverlayVisible(o, cycleFrame)) continue;
        } else if (o.fireFly) {
            // cFireFly::Update never reads the expiry at +0x10 either; it dies
            // when its point list runs out, which FireFlyStep reports.
        } else if (!o.LiveAt(t)) {
            continue;
        }
        int x = o.x * n, y = o.y * n;
        if (o.sstar) {
            // One Load per sprite, each taking a fresh point off the sequence.
            const std::size_t which =
                std::min<std::size_t>(static_cast<std::size_t>(sstarFrame),
                                      o.points.size() - 1);
            const std::size_t i = static_cast<std::size_t>(o.points[which]);
            const cImage& sprite = images_[o.frames[sstarFrame]];
            x = (o.path[i].first - sprite.Width() / 2) * n;
            y = (o.path[i].second - sprite.Height() / 2) * n;
        } else if (o.stars) {
            x = -(SceneDayOfMonth(t) * 295 / 31) * n;
            y = -(month_ * 26 / 12) * n;
        } else if (o.scrolls) {
            // seg7:0711, with startX = -width and travel = width + sceneWidth.
            // The crossing is a per-mille interpolation like cMoon's, so it is
            // the other effect supersampling reaches.
            const int wImg = images_[o.image].Width();
            const long p = ProgressFine(o.fire * 1000ull, ms, o.EndMs(), 1000L * n);
            x = -wImg * n + static_cast<int>((wImg + Width()) * p / 1000);
        } else if (o.walksList && !o.path.empty()) {
            // cMovImag::Move (seg16:1315). The index is quantised straight off
            // the per-mille progress, with no interpolation between points:
            //
            //     index = Progress * count / 1001
            //
            // The divisor is 0x3E9, pushed as a literal at seg16:1372, and the
            // odd 1001 is what keeps the index inside the list without a clamp,
            // since a progress of 1000 lands on count - 1. cFairy's sprite ramp
            // divides by the same 1001.
            //
            // The rect is then centred on the point, by cRect::CentreOnPoint at
            // seg16:140C, so the point is the middle of the sprite and not its
            // corner. cMovImag::Move takes its progress from the scene clock.
            // cFairy overrides Move to take it from EngineTick, then drives the
            // point index, the sprite and the stage stencil off that one value.
            // Splitting them puts the fairy somewhere its mask does not reach.
            const int p = o.fairy ? FairyProgress(ms, o.fire * 1000ull, o.Span())
                                  : ProgressMs(o.fire * 1000ull, ms, o.EndMs());
            const std::size_t i = std::min<std::size_t>(
                static_cast<std::size_t>(static_cast<long>(p) * o.path.size() / 1001),
                o.path.size() - 1);
            x = o.path[i].first * n;
            y = o.path[i].second * n;
            if (o.image >= 0) {
                x -= images_[o.image].Width() * n / 2;
                y -= images_[o.image].Height() * n / 2;
            }
        }
        // cFireFly loads no bitmap. Its scratch at +0x14 is a w by h image that
        // holds the pixels it covered, and each step blits those back before
        // saving the ones under the new point and filling the rectangle. That
        // bookkeeping only exists because the engine paints incrementally on top
        // of the last frame; this file rebuilds the surface from the pristine
        // backdrop every frame, so the save and restore have nothing to do and
        // drawing the rectangle at the current point is the same result.
        if (o.fireFly) {
            const int step = FireFlyStep(o, ms);
            if (step < 0) continue;
            const int fx = o.path[step].first * n, fy = o.path[step].second * n;
            drawn_.push_back(oi);
            for (int dy = 0; dy < o.fireFlyH * n; ++dy)
                for (int dx = 0; dx < o.fireFlyW * n; ++dx) {
                    const int px = fx + dx, py = fy + dy;
                    if (px < 0 || py < 0 || px >= w || py >= h) continue;
                    surface_[static_cast<std::size_t>(py) * w + px] = fireFlyIndex_;
                }
            continue;
        }

        int image = o.image;
        if (o.sstar) {
            image = o.frames[sstarFrame];
        } else if (!o.frames.empty()) {
            // cFairy::Move takes the sprite from the same per-mille progress
            // that drives the stage stencil, and the two have to agree: both run
            // on engine ticks, which finish the ramp at 0.96 of the span.
            const int p = cycleFrame >= 0
                ? cycleFrame
                : FairyProgress(ms, o.fire * 1000ull, o.Span());
            const int f = std::min<int>(p * kFairyFrames / 1001,
                                        static_cast<int>(o.frames.size()) - 1);
            image = o.frames[f];
        }
        if (image >= 0) {
            images_[image].DrawOnto(surface_.data(), w, h, x, y, Sky(o.sky, ms), n);
            drawn_.push_back(oi);
        }
    }
}

// A single key's palette, seg15:1140 at 0x1374 and 0x15F8.
//
// A key with no second palette is loaded straight from section 1 by
// cArtFile::LoadPalette (seg24:17C9). A key that names two loads both through
// cArtFile::LoadColorTable (seg24:0CAE), resizes the destination to 256 and
// runs the pair through the fader at the key's fixed mix.
void Scene::LoadKeyPalette(const ColorKey& key, cColorTable& dst) {
    // Held by value: PaletteFor appends to palCache_, so loading the second
    // palette moves the first one's cache entry and leaves a pointer to it
    // dangling. March goes black at 11:30 on the 31st reading that freed
    // memory, because the key there is the first to name 3011 alongside 3010.
    const auto* first = PaletteFor(key.palette);
    if (!first) return;
    const std::vector<PaletteEntry> a = *first;
    dst.SetCount(kPaletteSize);
    if (dst.Entries().size() < kPaletteSize) dst.Allocate();
    if (key.palette2 == 0) {
        for (int i = 0; i < kPaletteSize; ++i)
            dst[i] = i < static_cast<int>(a.size()) ? a[i] : PaletteEntry{};
        return;
    }
    const auto* second = PaletteFor(key.palette2);
    if (!second) return;
    const std::vector<PaletteEntry>& b = *second;
    for (int i = 0; i < kPaletteSize; ++i) {
        const PaletteEntry ea = i < static_cast<int>(a.size()) ? a[i] : PaletteEntry{};
        const PaletteEntry eb = i < static_cast<int>(b.size()) ? b[i] : PaletteEntry{};
        dst[i] = BlendEntry(ea, eb, key.mix);
    }
}

// The palette at `t`, transcribed from seg15:1140.
//
// The walk finds the bracketing pair of keys, keeps each one's palette in its
// own table, and blends the two by how far `t` has travelled between their
// times. The two tables slide: when the scene passes a key, the table built
// for the key ahead becomes the table for the key behind without being
// reloaded, which is the cache at cMonth+0x58 through +0x66.
//
// There is no reserved-slot rule anywhere in that path. An earlier version of
// this file treated (255,255,255) as "leave this slot alone", which was a claim
// taken on trust, not read. No entry is ever compared against white:
// cColorTable::LoadFromStream (seg24:1C0F) is a flat loop with no branch in it,
// cColorTable::GetEntry (seg24:1E3A) has none either, and seg15:1140 blends
// every index. White is white, and skipping those entries paints mountains
// black.
//
// The rebuild test at 0x179D has two arms. The one this file takes is the
// cycling arm: rebuild whenever the mix moved at all. The other arm rebuilds
// only once the mix has moved 25 per mille, and it is unreachable, because
// cMonth::vf0 at seg15:0149 sets the flag it tests to 1 and nothing writes it
// again.
void Scene::AdvancePaletteTo(std::uint32_t t) {
    const std::uint32_t clock = t;
    std::size_t prev = 0, next = 0;
    if (!BracketColorKeys(keys_, clock, prev, next, stepAtKey_)) return;

    if (prev != prevKey_) {
        if (prev == nextKey_) {
            tableA_ = tableB_;               // seg15:12AA, the slide
            nextKey_ = static_cast<std::size_t>(-1);
        } else {
            LoadKeyPalette(keys_[prev], tableA_);
        }
        prevKey_ = prev;
        lastMix_ = -1;
    }
    if (next != nextKey_) {
        LoadKeyPalette(keys_[next], tableB_);
        nextKey_ = next;
        lastMix_ = -1;
    }

    // Snapping is not what the engine does; it is here because seeing which
    // keyframe you are on is useful when checking the timeline against the data.
    const int mix = smoothPalette_
                        ? Progress(keys_[prev].time, clock, keys_[next].time)
                        : 0;
    if (mix == lastMix_) return;
    lastMix_ = mix;
    for (int i = 0; i < kPaletteSize; ++i)
        pal_[i] = BlendEntry(tableA_[i], tableB_[i], mix);
}

std::vector<PaletteEntry> Scene::ColorCurve(std::uint32_t stepSec) {
    std::vector<PaletteEntry> out;
    if (keys_.empty() || stepSec == 0 || baseSurface_.empty()) return out;

    std::uint64_t hist[kPaletteSize] = {};
    for (std::uint8_t i : baseSurface_) ++hist[i];
    const double total = static_cast<double>(baseSurface_.size());

    cColorTable a, b;
    for (cColorTable* t : {&a, &b}) {
        t->Init();
        t->SetCount(kPaletteSize);
        t->Allocate();
    }
    std::size_t haveA = static_cast<std::size_t>(-1);
    std::size_t haveB = static_cast<std::size_t>(-1);

    out.reserve(span_ / stepSec + 2);
    for (std::uint64_t t = 0; t <= span_; t += stepSec) {
        const std::uint32_t now = static_cast<std::uint32_t>(t);
        std::size_t prev = 0, next = 0;
        if (!BracketColorKeys(keys_, now, prev, next, stepAtKey_)) break;
        if (prev != haveA) { LoadKeyPalette(keys_[prev], a); haveA = prev; }
        if (next != haveB) { LoadKeyPalette(keys_[next], b); haveB = next; }
        const int mix = Progress(keys_[prev].time, now, keys_[next].time);
        double r = 0, g = 0, bl = 0;
        for (int i = 0; i < kPaletteSize; ++i) {
            if (!hist[i]) continue;
            const PaletteEntry e = BlendEntry(a[i], b[i], mix);
            r += static_cast<double>(hist[i]) * e.r;
            g += static_cast<double>(hist[i]) * e.g;
            bl += static_cast<double>(hist[i]) * e.b;
        }
        out.push_back(PaletteEntry{static_cast<std::uint8_t>(r / total),
                                   static_cast<std::uint8_t>(g / total),
                                   static_cast<std::uint8_t>(bl / total), 1});
    }
    return out;
}

// The schedule in section 7 is read by CyclingTimeline, which runs the install
// state machine across the month at load, and the phase arithmetic lives on
// BandLife. There is no scaling here: see the note in scene.hpp.

// seg8:1E8E, kept because the mechanism is read even though this file's
// keyframes never trigger it.
PaletteEntry BlendEntry(const PaletteEntry& a, const PaletteEntry& b, int mix) {
    const int w1 = mix, w0 = 1000 - mix;
    auto ch = [&](std::uint8_t x, std::uint8_t y) {
        const int xa = (x << 8) + x, yb = (y << 8) + y;   // seg24:1ECA
        return static_cast<std::uint8_t>(((xa * w0 + yb * w1) / 1000) >> 8);
    };
    return PaletteEntry{ch(a.r, b.r), ch(a.g, b.g), ch(a.b, b.b), 1};
}

// Effect colours are in the file, in the month's palettes, at the indices the
// effect's sprite uses. There is no runtime fill: the readers of the global
// colour object at DS:0x8F9C are cColorTable::Commit (seg24:1A15) and the DC
// setup at seg3:10E9. Neither is reachable from an effect class, and segments 7
// to 24 hold no other reader.

// The cCycOver family does not use the clock at all. cCycOver::Build subscribes
// to the band whose first or last entry equals its key, through
// cColorCycleList::FindBandByEndpoint (seg22:1E45), and cCycOver::Step
// (seg7:12AF) then watches that band's rotation offset: state 0 to 1 when it
// reaches the trigger, 1 to 2 when it leaves, 2 to 0 when it comes back, at
// which point the object dies. Because cCycOver::Draw (seg7:13A8) draws in
// states 1 and 2, the effect is visible for exactly one revolution, starting at
// the trigger.
//
// A band advances by at most one step a frame -- the highest rate in the file is
// 3300 against a threshold of 4915 -- so the offset visits every value in turn
// and the state machine reduces to a pair of step counts: the first step at or
// after the spawn that is congruent to the trigger, and that step plus one whole
// extent.
//
// The band is chosen at the moment the effect spawns, not at the moment it is
// drawn. An effect whose key matched nothing then never appears at all, because
// Build discards it. One whose band is later retired dies when
// cColorCycleInfo's destructor nulls its back-pointer through OnCycleGone.
bool Scene::CycleWindow(const Overlay& o, std::uint64_t fireFrame, int trigger,
                        std::uint64_t& on, std::uint64_t& off) const {
    const BandLife* band = cycling_.FindByEndpoint(o.bandKey, fireFrame);
    if (!band || band->rate == 0 || !band->LiveAt(frame_)) return false;
    const std::uint64_t extent = band->Extent();
    if (static_cast<std::uint64_t>(trigger) >= extent) return false;
    const std::uint64_t atFire = band->StepsAt(fireFrame);
    const std::uint64_t first =
        atFire + (extent + trigger - atFire % extent) % extent;
    on = std::max(band->FrameOfStep(first), fireFrame);
    off = band->FrameOfStep(first + extent);
    return off > on;
}

bool Scene::CycleOverlayVisible(const Overlay& o, int& frame) const {
    std::uint64_t on = 0, off = 0;
    const std::uint64_t fire = FrameOf(o.fire * 1000ull);
    if (frame_ < fire) return false;
    if (!CycleWindow(o, fire, o.trigger, on, off)) return false;
    if (frame_ < on || frame_ >= off) return false;
    frame = static_cast<int>((frame_ - on) * 1000 / (off - on));
    return true;
}

// cFireFly::Update (seg10:0F8C), run forward from the spawn.
//
//     if (EngineTick() < deadline) return alive          // 0x0FDE
//     draw at point[i]
//     if (++i >= count) return dead                      // 0x124D
//     deadline = EngineTick() + ticks                    // 0x1315
//
// The deadline is re-based on the tick the object actually saw, not on the one
// it was aiming for, so a late frame pushes every later step out with it and
// there is no closed form. The list is a few hundred points at most, so this
// walks it. April, May and June pass 5 ticks, which is 80ms and shorter than the
// 124ms grid, so those move on every simulation frame; September passes 20,
// which is 320ms, and moves on every third.
int Scene::FireFlyStep(const Overlay& o, std::uint64_t ms) const {
    if (o.path.empty()) return -1;
    const std::uint64_t fire = o.fire * 1000ull;
    if (ms < fire) return -1;
    std::size_t next = 0;                             // binary +0x22
    std::uint64_t deadline = fire / kEngineTickMs;    // binary +0x24
    int shown = -1;
    for (std::uint64_t at = fire; at <= ms; at += kSimTickMs) {
        const std::uint64_t tick = at / kEngineTickMs;
        // Short of the deadline Update returns without touching anything, and
        // the pixel stays where the last fill put it.
        if (tick < deadline) continue;
        shown = static_cast<int>(next);
        if (++next >= o.path.size()) return -1;
        deadline = tick + static_cast<std::uint64_t>(o.fireFlyTicks);
    }
    return shown;
}

// cSStar::Update (seg20:069E) arms the object on the second its next-frame time
// comes round, and cSStar::Step (seg20:05B0) then runs the cCycOver machine for
// one revolution of the band, at the end of which it steps to the next sprite
// and picks a fresh random point. So sprite k is on screen for the revolution
// that starts at or after fire + k * step, and the object dies after the last
// one. An event with no span shows a single frame, the one RandomBelow picked.
bool Scene::SStarVisible(const Overlay& o, int& frame) const {
    if (o.points.empty()) return false;
    const int count = o.sstarStep ? static_cast<int>(o.frames.size()) : 1;
    for (int k = 0; k < count; ++k) {
        const std::uint64_t at = FrameOf(
            (o.fire + static_cast<std::uint32_t>(k) * o.sstarStep) * 1000ull);
        if (frame_ < at) break;
        std::uint64_t on = 0, off = 0;
        if (!CycleWindow(o, at, 0, on, off)) return false;
        if (frame_ >= on && frame_ < off) {
            frame = o.sstarStep ? k : o.spriteChoice;
            return true;
        }
    }
    return false;
}

void Scene::Render(std::uint64_t ms, std::uint8_t* rgb) {
    const std::uint32_t t = static_cast<std::uint32_t>(ms / 1000);
    // The engine never renders before its seek. A caller that steps
    // backwards has scrubbed, so treat it as one.
    if (t < seekTime_) SeekTo(t);
    frame_ = FrameOf(ms);
    if (!cycleEvents_.empty()) {
        const std::uint16_t set = CycleSetAt(cycleEvents_, t);
        if (set != 0xFFFF) activeSet_ = static_cast<int>(set);
    }
    cycling_.LiveAt(frame_, liveBands_);
    AdvancePaletteTo(t);
    // cColorCycleList::ApplyTo (seg22:13C1): each live band rotated into the
    // freshly built palette by the offset that band has reached.
    shown_ = pal_;
    for (const BandLife* b : liveBands_) {
        const std::int16_t low = static_cast<std::int16_t>(b->low);
        const std::int16_t high = static_cast<std::int16_t>(b->high);
        const std::uint16_t extent = b->Extent();
        if (extent <= 1) continue;
        const std::uint64_t milli = b->StepsMilliAt(frame_);
        const int phase = static_cast<int>(milli / 1000 % extent);
        const int frac = static_cast<int>(milli % 1000);
        if (!blendCycling_ || frac == 0) {
            shown_.RotateBand(low, high, static_cast<std::int16_t>(phase));
            continue;
        }
        // The engine steps a band by whole entries, so a slow rate visibly
        // clunks from one colour to the next. Blending across the step is not
        // something it does; it is here because a waterfall at three steps a
        // second reads as a series of jumps otherwise.
        cColorTable here = pal_, next = pal_;
        here.RotateBand(low, high, static_cast<std::int16_t>(phase));
        next.RotateBand(low, high, static_cast<std::int16_t>((phase + 1) % extent));
        const int first = std::min(low, high), last = std::max(low, high);
        for (int i = first; i <= last && i < kPaletteSize; ++i)
            shown_[i] = BlendEntry(here[i], next[i], frac);
    }
    Compose(ms);
    if (super_ == 1) {
        for (std::size_t i = 0; i < surface_.size(); ++i) {
            const PaletteEntry& e = shown_[surface_[i]];
            rgb[i * 3] = e.r; rgb[i * 3 + 1] = e.g; rgb[i * 3 + 2] = e.b;
        }
        return;
    }
    // Resolve the colour and average in one pass. Averaging palette indices is
    // meaningless, so the lookup has to come before the sum; that order is
    // forced. The resolved image never has to exist, though. A 256-entry palette
    // stays in cache. A full-size RGB intermediate is 30MB at 8x, falls out of
    // cache, and costs more than the arithmetic.
    const int n = super_, w = Width(), h = Height(), sw = w * n, sh = h * n;
    if (!feather_) {
        const int area = n * n;
        for (int y = 0; y < h; ++y)
            for (int x = 0; x < w; ++x) {
                int r = 0, g = 0, b = 0;
                for (int sy = 0; sy < n; ++sy) {
                    const std::uint8_t* row =
                        &surface_[static_cast<std::size_t>(y * n + sy) * sw + x * n];
                    for (int sx = 0; sx < n; ++sx) {
                        const PaletteEntry& e = shown_[row[sx]];
                        r += e.r;
                        g += e.g;
                        b += e.b;
                    }
                }
                const std::size_t o = (static_cast<std::size_t>(y) * w + x) * 3;
                rgb[o] = static_cast<std::uint8_t>(r / area);
                rgb[o + 1] = static_cast<std::uint8_t>(g / area);
                rgb[o + 2] = static_cast<std::uint8_t>(b / area);
            }
        return;
    }
    // The triangular window, two output pixels wide. Weight w(d) falls linearly
    // from the centre of the output pixel to n superpixels either side. The total
    // response is then flat wherever the source sits, which stops the pulse and
    // softens the still art in the same stroke.
    if (static_cast<int>(tent_.size()) != 2 * n) {
        tent_.assign(2 * n, 0);
        for (int i = 0; i < 2 * n; ++i) {
            const int d = 2 * i + 1 - 2 * n;              // twice the offset
            tent_[i] = 2 * n - (d < 0 ? -d : d);
        }
    }
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x) {
            long r = 0, g = 0, b = 0, total = 0;
            for (int sy = 0; sy < 2 * n; ++sy) {
                int py = y * n + sy - n / 2;
                py = py < 0 ? 0 : (py >= sh ? sh - 1 : py);
                const std::uint8_t* row =
                    &surface_[static_cast<std::size_t>(py) * sw];
                for (int sx = 0; sx < 2 * n; ++sx) {
                    int px = x * n + sx - n / 2;
                    px = px < 0 ? 0 : (px >= sw ? sw - 1 : px);
                    const int wt = tent_[sy] * tent_[sx];
                    const PaletteEntry& e = shown_[row[px]];
                    r += e.r * wt;
                    g += e.g * wt;
                    b += e.b * wt;
                    total += wt;
                }
            }
            const std::size_t o = (static_cast<std::size_t>(y) * w + x) * 3;
            rgb[o] = static_cast<std::uint8_t>(r / total);
            rgb[o + 1] = static_cast<std::uint8_t>(g / total);
            rgb[o + 2] = static_cast<std::uint8_t>(b / total);
        }
}

// The same exposure idea on the millisecond clock, for clips fast enough that
// one engine frame every few minutes would strobe. A cycling band rotating
// several times between two output frames lands on an arbitrary phase each
// time; averaging across the interval turns that into the blur it would be if
// you watched it speeded up, not a flicker.
void Scene::RenderAveragedMs(std::uint64_t ms, std::uint64_t span, int samples,
                             std::uint8_t* rgb) {
    if (samples < 1) samples = 1;
    const std::size_t n = static_cast<std::size_t>(Width()) * Height() * 3;
    if (samples == 1) { Render(ms, rgb); return; }
    accum_.assign(n, 0);
    std::vector<std::uint8_t> one(n);
    for (int s = 0; s < samples; ++s) {
        Render(ms + span * static_cast<std::uint64_t>(s) / samples, one.data());
        for (std::size_t i = 0; i < n; ++i) accum_[i] += one[i];
    }
    for (std::size_t i = 0; i < n; ++i)
        rgb[i] = static_cast<std::uint8_t>(accum_[i] / samples);
}

void Scene::RenderAveraged(std::uint32_t t, std::uint32_t span, int samples,
                           std::uint8_t* rgb) {
    if (samples < 1) samples = 1;
    const std::size_t n = static_cast<std::size_t>(Width()) * Height() * 3;
    if (samples == 1) { RenderSecond(t, rgb); return; }
    accum_.assign(n, 0);
    std::vector<std::uint8_t> one(n);
    for (int s = 0; s < samples; ++s) {
        const std::uint32_t st = t + static_cast<std::uint32_t>(
            (static_cast<std::uint64_t>(span) * s) / samples);
        RenderSecond(st, one.data());
        for (std::size_t i = 0; i < n; ++i) accum_[i] += one[i];
    }
    for (std::size_t i = 0; i < n; ++i)
        rgb[i] = static_cast<std::uint8_t>(accum_[i] / samples);
}

}  // namespace lw
