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

// A 1bpp full-scene stencil, the shape cMonth+0x44 always holds.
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
// passes 2 and March's kind 42, the only cTMOver, passes 3. Classes whose Load
// has not been read carry no mode, and those fall back to trying each source in
// turn, which is a guess and is marked as one.
// The nth argument of an arm's constructing call, when it is a literal.
// tools/kinds.py lifts these straight out of the month's vf8, so a constant
// here comes from the binary rather than from a reader's notes.
// The nth argument counts commas, not numbers. Counting numbers instead reads
// `cTDiss::Spawn(ev+0x0E, now, 5, 3)` as if its first argument were 5, which is
// the ramp length in minutes, and every full-scene weather sheet then tried to
// load bitmap 5 and was dropped for having no image.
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
// cCycOver::Step compares against zero, so the sprites of one burst come up in
// this order rather than together. Every other class in the family keeps the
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

// cFairy::Load (seg9:0028) at phase 0 switches on the spawning event's object
// and loads a stage stencil into the month's +0x44. Which family it picks comes
// from the mode cFairy::Spawn was given, 5 for June and 7 for April, and the
// stages grow: 4100 to 4106 and 6100 to 6105. Object 308 in April instead
// clears the object's own +0x3E so nothing is masked at all, and 309 and 310
// are the flying sprite rather than a stage.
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
    // `id`. Nine of the arms pass it as a literal rather than the event's obj,
    // and every event reaching one of those arms carries obj 0xFFFF, so
    // resolving the bitmap from the event dropped all of them: February's
    // aurora is kinds 32 and 43, bitmaps 2010 and 2015, and the same shape
    // covers January's 1021, May's 5048 and 5049, September's 9062, November's
    // 11003 and December's 12090 and 12091.
    std::uint16_t placeId = e.obj;
    if (std::strcmp(placedBy, "imm") == 0) {
        const int literal = KindArg(args, 0);
        if (literal >= 0) {
            placeId = static_cast<std::uint16_t>(literal);
            o.image = ImageFor(placeId);
        }
    }

    // cTMOver::Load (seg21:1BE7) is cTOver::Load followed by BuildMask, and
    // cTMOver::Draw combines that mask with the month's own stencil at +0x44
    // before blitting (seg21:1C9B). Plain cTOver::Draw takes no stencil at all.
    if (std::strcmp(effect, "cTMOver") == 0) o.sky = true;

    // cCloud::Load (seg7:04C4) does not look the param up anywhere: it calls
    // cPoint::Set(pt, 0, event->param) and centres its rectangle on that, so
    // the param is the y. It then shifts the rectangle left by its own width
    // and records the sweep as width(cloud) + width(scene), the whole crossing.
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
    // month's arm rather than from the event: 154 for the kind 5 arms and 158
    // for the kind 31 ones. It allocates a scratch the size of the month's
    // backdrop, then offsets the source rectangle into the star bitmap by
    //
    //     dx = SceneDayOfMonth * 295 / 31    dy = SceneMonth * 26 / 12
    //
    // through cRect::Offset (seg18:1BF8), so the constellations drift across a
    // month and down across a year. Composing the window at the origin is the
    // same as drawing the whole star bitmap at (-dx, -dy) and clipping.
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
    // count and picks a uniformly random point, and cSStar::Load re-runs every
    // frame, so the engine re-randomises it continuously. A renderer that has
    // to be reproducible cannot do that, so this picks one point per event and
    // keeps it: the distribution is the same, the flicker is not.
    // cSStar::Spawn (seg20:027B) is Spawn(base, frames, list, key): the sprite
    // ids are base to base + frames - 1, and the count is the month's, not a
    // constant. This file used to take a fixed base + 6 to base + 10, which
    // names records that mostly do not exist: February authors 2150 to 2155
    // and the fixed window asked for 2156 to 2160, so February's twinkles have
    // never once been drawn.
    //
    // cSStar::Load (seg20:02FB) picks the point with LoadRandomPoint from the
    // list, every time it runs, and cSStar::Step (seg20:05B0) runs it again on
    // each completed revolution of the band: the sprite steps to the next id at
    // a new random point. An event with a positive arg plays the whole ramp
    // that way and Spawn records the expiry at +0x36; one with no arg shows a
    // single random frame, chosen by RandomBelow(frames), for one revolution.
    //
    // The engine's own randomness cannot be reproduced, so the point is drawn
    // from the list by a deterministic mix of the event time and the frame
    // index. The distribution is the list's, the sequence is not the engine's.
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
        o.bandKey = KindArg(args, 3);
        const int list = KindArg(args, 2);
        if (list >= 0) o.path = PathFor(static_cast<std::uint16_t>(list));
        if (o.path.empty()) return;
        // Load divides the event's own span by one less than the frame count
        // and steps a next-frame time by it, so the ramp is spread across the
        // whole event rather than run off consecutive revolutions.
        const std::uint32_t span = o.Span();
        if (span > 0 && o.frames.size() > 1)
            o.sstarStep = span / static_cast<std::uint32_t>(o.frames.size() - 1);
        o.placed = true;
        return;
    }

    // cTDiss::Spawn(id, now, minutes, mode) carries its own placement mode as
    // its fourth argument, on a different numbering from cTOver::Load's:
    //
    //   1  section 8 point at the id the arm passes
    //   2  section 4 point list at the event's param
    //   3  the origin, (0,0)
    //
    // Mode 3 is how a whole-scene weather overlay is placed, and it is most of
    // what this class does: January's kind 9 is a 345x454 snow sheet at (0,0),
    // and with no rule for cTDiss at all the port dropped every one of them.
    // That is why the snow and rain moments rendered as bare backdrops.
    //
    // The dissolve those names imply never runs. cTDiss::Spawn computes the
    // ramp bounds from `minutes` and then overwrites both with the event's time
    // and expiry four instructions later, to the same ES:BX, so the phase is 3
    // for the whole life and cTDiss::Step returns at its first line. Drawing it
    // opaque for its lifetime is what the binary does.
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
    if (std::strcmp(effect, "cFirewrk") == 0) {
        o.bandKey = static_cast<int>(e.param);
        o.trigger = FireworkTrigger(e.obj);
    } else if (std::strcmp(effect, "cCycNM") == 0)
        o.bandKey = KindArg(args, 2);

    // Modes 1 and 2 finish with cRect::Offset, so the point is the sprite's
    // top left. Mode 3 finishes with cRect::CentreOnPoint and takes its point
    // from cArtFile::LoadRandomPointInto rather than walking the list: the
    // sprite lands on one point of the list and stays there. March's kind 42 is
    // the only arm that passes 3, and this file used to walk it end to end,
    // which is a movement the class does not have.
    if (mode == 1) {
        o.placed = PointFor(placeId, o.x, o.y);
        return;
    }
    if (mode == 2) {
        o.placed = e.param != ArtEvent::kNone && PointFor(e.param, o.x, o.y);
        return;
    }
    if (mode == 3) {
        if (e.param != ArtEvent::kNone) o.path = PathFor(e.param);
        if (!o.path.empty()) {
            const std::size_t i = e.time % o.path.size();
            o.x = o.path[i].first;
            o.y = o.path[i].second;
            o.path.clear();
            if (o.image >= 0) {
                o.x = static_cast<std::int16_t>(o.x - images_[o.image].Width() / 2);
                o.y = static_cast<std::int16_t>(o.y - images_[o.image].Height() / 2);
            }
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
        // cFireFly::Load(colour, width, height, ticks). The first argument is a
        // palette index, not a bitmap id: the four months pass 136, 152, 190 and
        // 232, which are 0x88, 0x98, 0xBE and 0xE8, and none of them resolves in
        // section 0. This port previously filled with the nearest entry to the
        // pure blue that FillImageRect (seg3:0000) hands CreateSolidBrush, which
        // made May's night watchman a blue dot. The authored index is the better
        // reading of the two, and it is the one the month actually carries.
        o.path = PathFor(e.obj);
        o.fireFly = true;
        const int colour = KindArg(args, 0);
        if (colour > 0 && colour < 256) o.fireFlyIndex = colour;
        const int fw = KindArg(args, 1), fh = KindArg(args, 2);
        if (fw > 0) o.fireFlyW = fw;
        if (fh > 0) o.fireFlyH = fh;
        const int ticks = KindArg(args, 3);
        if (ticks > 0) o.fireFlyStepMs = ticks * 16;
    } else if (std::strcmp(effect, "cFairy") == 0 ||
               std::strcmp(effect, "cMovImag") == 0) {
        if (e.param != ArtEvent::kNone) o.path = PathFor(e.param);
        o.walksList = true;
        // cMovImag::Draw (seg16:15BA) folds the month's +0x44 into the scratch
        // mask before blitting whenever the object's +0x3E is set, and cFairy
        // only clears it for April's object 308. So the fairy's glow is cut to
        // whichever stage stencil is currently loaded, which is the whole
        // mechanism of the lights coming up a region at a time.
        if (std::strcmp(effect, "cFairy") == 0) o.sky = true;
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
        // cCycOver::Build (seg7:105F) sets the rectangle to the bitmap's own
        // bounds and then *centres* it on the section 8 point, through
        // cRect::CentreOnPoint (seg25:0023). cCycNM is the one subclass that
        // translates by the point instead, with cRect::Offset.
        //
        // July's kind 28 arm passes the event's obj twice, once as the bitmap
        // id and once as the point id: all 278 of July's kind 28 objs resolve
        // in section 8 and in section 0. cSStar does not come through here at
        // all -- none of July's 243 kind 19 objs resolve in either section,
        // because cSStar ignores the section 8 path and picks a uniformly
        // random point from a section 4 list whose id is an arm literal
        // (seg24:0989). Extracting those literals is what is still owed.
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
    // one of cFairy's own stage stencils, while April and May load nothing at
    // all and so mask nothing.
    // cMay::vf7 loads its stencil through a shared helper rather than inline,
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
            Overlay o;
            o.fire = e.time;
            o.end = e.End();
            o.kind = e.kind;
            o.obj = e.obj;
            o.param = e.param;
            o.instant = (e.arg == 0);
            o.image = ImageFor(e.obj);
            Place(o, e, month);
            // cStars and cCloud are both deliberately larger than the scene and
            // are clipped into it, and cFireFly carries no bitmap at all. What
            // is left out is a sprite this port still has no placement rule for,
            // which would otherwise land across the frame at the wrong scale.
            const bool oversize =
                o.image >= 0 && (images_[o.image].Width() > base_.Width() ||
                                 images_[o.image].Height() > base_.Height());
            // An effect with a sprite ramp carries no single bitmap: cFairy's
            // kind 3 events for objects 309 and 310 name no section 0 record
            // at all, because the sprite comes from the ramp 300 to 308. The
            // gate used to require o.image, so June's only fairy event on the
            // 27th was dropped and that moment rendered as a bare backdrop.
            if (o.placed && (o.fireFly || o.image >= 0 || !o.frames.empty()) &&
                (!oversize || o.scrolls || o.stars))
                overlays_.push_back(o);
        }
        // The stencil cFairy leaves behind persists until the next fairy event
        // replaces it, so it is a timeline rather than a property of any one
        // overlay. Only April and June reach this at all.
        const binary::MonthKinds& mk = binary::kMonthKinds[month - 1];
        for (std::size_t i = 0; i < mk.count; ++i) {
            if (std::strcmp(mk.kinds[i].effect, "cFairy") != 0) continue;
            const int mode = KindArg(mk.kinds[i].args, 1);
            for (const auto& e : evs) {
                if (e.kind != mk.kinds[i].kind) continue;
                const std::uint16_t id = FairyStencil(e.obj, mode);
                if (!id) continue;
                std::size_t at = stencilCache_.size();
                for (std::size_t k = 0; k < stencilCache_.size(); ++k)
                    if (stencilCache_[k].first == id) { at = k; break; }
                if (at == stencilCache_.size())
                    stencilCache_.emplace_back(id, StencilFor(id));
                if (stencilCache_[at].second.Width())
                    stencilTimeline_.emplace_back(e.time, at);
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
        std::sort(overlays_.begin(), overlays_.end(),
                  [](const Overlay& a, const Overlay& b) { return a.fire < b.fire; });
    }

    for (cColorTable* t : {&pal_, &tableA_, &tableB_}) {
        t->Init();
        t->SetCount(kPaletteSize);
        t->Allocate();
    }
    baseSurface_.assign(static_cast<std::size_t>(Width()) * Height(), 0);
    for (int y = 0; y < Height(); ++y)
        for (int x = 0; x < Width(); ++x)
            baseSurface_[static_cast<std::size_t>(y) * Width() + x] = base_.PixelAt(x, y);
    surface_ = baseSurface_;
    // cMonth::SeekTo installs the set for the current moment before the first
    // frame, so the scene is never rendered with no bands live.
    AdvanceCyclingTo(0);
    return true;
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

// seg15:185E again, but over milliseconds. The .ART authors its times in whole
// seconds and this port used to render on them, which pinned every effect to one
// engine frame per second however fast the clip was played: a 60fps clip showed
// sixty copies of each second. The engine accepts a frame every 62ms, so the
// render clock has to be finer than the data's own resolution.
static int ProgressMs(std::uint64_t a, std::uint64_t t, std::uint64_t b) {
    if (t <= a || b <= a) return 0;
    if (t >= b) return 1000;
    return static_cast<int>((t - a) * 1000 / (b - a));
}

void Scene::Compose(std::uint64_t ms) {
    const std::uint32_t t = static_cast<std::uint32_t>(ms / 1000);
    const int w = Width(), h = Height();
    std::memcpy(surface_.data(), baseSurface_.data(), surface_.size());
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
        const int p = ProgressMs(m.start * 1000ull, ms, m.end * 1000ull);
        const std::int16_t mx =
            static_cast<std::int16_t>(m.x0 + (m.x1 - m.x0) * p / 1000);
        const std::int16_t my =
            static_cast<std::int16_t>(m.y0 + (m.y1 - m.y0) * p / 1000);
        // The traversed point is the sprite's centre, not its corner:
        // cMoon's move builds a cPoint from the interpolated position and hands
        // it to cRect::CentreOnPoint (seg16:094D), as its Load does once at
        // seg16:0687. That matters most for the halo. January's kind 38 objects
        // are a 125x125 and a 157x157 gradient with a hole at the middle, and
        // the hole is where the moon goes: anchoring by the corner instead put
        // the halo most of its own width away from the disc it belongs to.
        images_[m.image].DrawOnto(surface_.data(), w, h,
                                  mx - images_[m.image].Width() / 2,
                                  my - images_[m.image].Height() / 2, Sky(true, t));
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
        const bool live = o.bandKey >= 0 ? o.fire * 1000ull <= ms : o.LiveAt(t);
        if (!live) continue;
        auto it = newest.find(o.slot);
        if (it == newest.end() || overlays_[it->second].fire <= o.fire)
            newest[o.slot] = i;
    }

    // cXxx::vf6 is a flat hand-written sequence of null-checked draws, not a
    // loop over a container, so the order it touches the month's slots is the
    // z-order: last drawn is on top. tools/kinds.py lifts that sequence. Drawing
    // in event order instead, which is what this file used to do, composites in
    // an order the engine never used.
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
    // fills. Nothing else is left over, so painting those last is the same
    // composite the engine ends up with.
    for (std::size_t i = 0; i < overlays_.size(); ++i)
        if (!taken[i]) painted.push_back(i);

    for (std::size_t oi : painted) {
        const Overlay& o = overlays_[oi];
        if (o.slot && !o.isList) {
            auto it = newest.find(o.slot);
            if (it == newest.end() || it->second != oi) continue;
        }
        // The cCycOver family ignores the expiry entirely and lives by its
        // band's rotation instead, so LiveAt does not apply to it.
        int cycleFrame = -1;
        int sstarFrame = -1;
        if (o.sstar) {
            if (!SStarVisible(o, ms, sstarFrame)) continue;
        } else if (o.bandKey >= 0) {
            if (!CycleOverlayVisible(o, ms, cycleFrame)) continue;
        } else if (!o.LiveAt(t)) {
            continue;
        }
        std::int16_t x = o.x, y = o.y;
        if (o.sstar) {
            const std::size_t i = SStarPoint(o, sstarFrame);
            const cImage& sprite = images_[o.frames[sstarFrame]];
            x = static_cast<std::int16_t>(o.path[i].first - sprite.Width() / 2);
            y = static_cast<std::int16_t>(o.path[i].second - sprite.Height() / 2);
        } else if (o.stars) {
            x = static_cast<std::int16_t>(-(SceneDayOfMonth(t) * 295 / 31));
            y = static_cast<std::int16_t>(-(month_ * 26 / 12));
        } else if (o.scrolls) {
            // seg7:0711, with startX = -width and travel = width + sceneWidth.
            const int wImg = images_[o.image].Width();
            const int p = ProgressMs(o.fire * 1000ull, ms, o.EndMs());
            x = static_cast<std::int16_t>(-wImg + (wImg + w) * p / 1000);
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
            // The rect is then centred on the point (cRect::CentreOnPoint at
            // seg16:140C), where this port used to draw from the corner.
            const int p = ProgressMs(o.fire * 1000ull, ms, o.EndMs());
            const std::size_t i = std::min<std::size_t>(
                static_cast<std::size_t>(static_cast<long>(p) * o.path.size() / 1001),
                o.path.size() - 1);
            x = o.path[i].first;
            y = o.path[i].second;
            if (o.image >= 0) {
                x = static_cast<std::int16_t>(x - images_[o.image].Width() / 2);
                y = static_cast<std::int16_t>(y - images_[o.image].Height() / 2);
            }
        } else if (o.path.size() > 1) {
            // The fallback for a class whose Load has not been read and whose
            // event resolves to a point list. A display choice, not a reading:
            // constant speed from the first point to the last.
            const double span = static_cast<double>(o.Span()) * 1000.0;
            const double u = span > 0 ? (ms - o.fire * 1000ull) / span : 0.0;
            const double fi = u * (o.path.size() - 1);
            const std::size_t i0 = static_cast<std::size_t>(fi);
            const std::size_t i1 = std::min(i0 + 1, o.path.size() - 1);
            const double fr = fi - i0;
            x = static_cast<std::int16_t>(o.path[i0].first +
                    (o.path[i1].first - o.path[i0].first) * fr);
            y = static_cast<std::int16_t>(o.path[i0].second +
                    (o.path[i1].second - o.path[i0].second) * fr);
        }
        // cFireFly loads no bitmap. Its Load builds a w by h scratch that
        // nothing is ever drawn into, and each step restores the pixels it
        // saved at the previous point, saves the ones under the new point and
        // fills the rectangle. FillImageRect (seg3:0000) fills with
        // CreateSolidBrush(0x00FF0000), a plain RGB blue: the colour byte the
        // month passes is stored at +0x28 and never read. What that blue
        // resolves to on an indexed surface is a GDI nearest-match against the
        // realised palette, which is the part below that is derived rather than
        // read.
        if (o.fireFly) {
            if (o.path.empty()) continue;
            const std::size_t step =
                static_cast<std::size_t>((ms - o.fire * 1000ull) / o.fireFlyStepMs);
            if (step >= o.path.size()) continue;
            const int fx = o.path[step].first, fy = o.path[step].second;
            for (int dy = 0; dy < o.fireFlyH; ++dy)
                for (int dx = 0; dx < o.fireFlyW; ++dx) {
                    const int px = fx + dx, py = fy + dy;
                    if (px < 0 || py < 0 || px >= w || py >= h) continue;
                    surface_[static_cast<std::size_t>(py) * w + px] =
                        static_cast<std::uint8_t>(o.fireFlyIndex);
                }
            continue;
        }

        int image = o.image;
        if (o.sstar) {
            image = o.frames[sstarFrame];
        } else if (!o.frames.empty()) {
            const int p = cycleFrame >= 0
                ? cycleFrame
                : ProgressMs(o.fire * 1000ull, ms, o.EndMs());
            const int f = std::min<int>(p * kFairyFrames / 1001,
                                        static_cast<int>(o.frames.size()) - 1);
            image = o.frames[f];
        }
        if (image >= 0)
            images_[image].DrawOnto(surface_.data(), w, h, x, y, Sky(o.sky, t));
    }
}

// One key's own palette, seg15:1140 at 0x1374 and 0x15F8.
//
// A key with no second palette is loaded straight from section 1 by
// cArtFile::LoadPalette (seg24:17C9). A key that names two loads both through
// cArtFile::LoadColorTable (seg24:0CAE), resizes the destination to 256 and
// runs the pair through the fader at the key's own fixed mix.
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
// for the key ahead becomes the table for the key behind rather than being
// reloaded, which is the cache at cMonth+0x58 through +0x66.
//
// There is no reserved-slot rule anywhere in that path. An earlier version of
// this file treated (255,255,255) as "leave this slot alone", which was a claim
// taken on trust rather than read. Nothing in seg24:1C0F, seg24:1E3A or
// seg15:1140 tests for it. White is white, and skipping those entries is what
// painted mountains black.
//
// The rebuild test at 0x179D has two arms. The one this file takes is the
// cycling arm: rebuild whenever the mix moved at all. The other arm rebuilds
// only once the mix has moved 25 per mille, and it is unreachable, because
// cMonth::vf0 at seg15:0149 sets the flag it tests to 1 and nothing writes it
// again.
void Scene::AdvancePaletteTo(std::uint32_t t) {
    const std::uint32_t clock = t;
    std::size_t prev = 0, next = 0;
    if (!BracketColorKeys(keys_, clock, prev, next)) return;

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

    const int mix = Progress(keys_[prev].time, clock, keys_[next].time);
    if (mix == lastMix_) return;
    lastMix_ = mix;
    for (int i = 0; i < kPaletteSize; ++i)
        pal_[i] = BlendEntry(tableA_[i], tableB_[i], mix);
}

// seg15:1F5C. The schedule in section 7 names, for each moment, the section 2
// set of bands that is live from then on; passing one installs its bands in
// place of the previous set. The engine keeps the next event's time in
// cMonth+0x40 so it only rescans when that time is reached, which matters to it
// and not to us, so the set is simply looked up each time.
void Scene::AdvanceCyclingTo(std::uint32_t t) {
    if (cycleEvents_.empty()) return;
    const std::uint16_t set = CycleSetAt(cycleEvents_, t);
    if (set == 0xFFFF) return;
    // The bands rotate from the moment their set goes live, so the schedule
    // entry's own time is the origin the phase is measured from.
    std::uint32_t installedAt = 0;
    for (const auto& e : cycleEvents_)
        if (e.time <= t && e.set == set) installedAt = e.time;
    if (static_cast<int>(set) == activeSet_) {
        setInstalledAt_ = installedAt;
        return;
    }
    activeSet_ = static_cast<int>(set);
    setInstalledAt_ = installedAt;
    bands_.clear();
    const auto* rec = art_->Find(2, set);
    if (!rec) return;
    // seg22:17A1: a version word, a count, then three words per band.
    const auto cb = art_->Load(*rec);
    auto rd = [&cb](std::size_t o) {
        return static_cast<std::uint16_t>(cb[o] | (cb[o + 1] << 8));
    };
    const int n = cb.size() >= 4 ? rd(2) : 0;
    for (int i = 0; i < n && 4 + i * 6 + 6 <= static_cast<int>(cb.size()); ++i) {
        cColorCycleInfo c;
        c.Init();
        c.low = rd(4 + i * 6);
        c.high = rd(6 + i * 6);
        c.rate = rd(8 + i * 6);
        bands_.push_back(c);
    }
}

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
// setup at seg3:10E9, and neither is reachable from an effect class. Segments 7
// to 24 contain no other reader.

// cColorCycleInfo::Advance (seg22:0F75) adds `rate` to an accumulator once per
// call and steps the band by one whenever it reaches 0x1333, subtracting it.
// One call happens per accepted frame, and cArt::Idle (seg23:103B) accepts a
// frame every 62ms of real time, and scene time runs at 1.0x real time, so the
// number of calls between two scene times is fixed rather than caller-chosen:
//
//     frames = elapsed_ms / 62
//     phase  = (frames * rate / 0x1333) mod extent
//
// which is the same walk in closed form. It replaces the step count this
// function used to take from whoever was rendering, which was the last
// caller-chosen number left in the transcribed layer.
//
// One caveat that is read but not settled. cMonth::vf4 alternates a simulation
// tick with a paint tick, and the band advance sits on one of the two, so the
// true divisor may be 124ms in a scene that damages every frame. Establishing
// that needs the damage path proved unconditional, which it is not yet.
std::uint16_t Scene::BandPhase(const cColorCycleInfo& band, std::uint64_t ms) const {
    const std::uint64_t from = setInstalledAt_ * 1000ull;
    if (band.rate == 0 || ms <= from) return 0;
    const std::uint64_t frames = (ms - from) / kFrameMs;
    const std::uint64_t steps =
        frames * band.rate / cColorCycleInfo::kStepThreshold;
    return static_cast<std::uint16_t>(steps % band.Extent());
}

// The cCycOver family does not use the clock at all. cCycOver::Build subscribes
// to the band whose first or last entry equals its key, through
// cColorCycleList::FindBandByEndpoint (seg22:1E45), and cCycOver::Step
// (seg7:12AF) then watches that band's rotation offset: state 0 to 1 when it
// reaches the trigger, 1 to 2 when it leaves, 2 to 0 when it comes back, at
// which point the object dies. cCycOver::Draw (seg7:13A8) draws in states 1 and
// 2, so the effect is visible for exactly one revolution starting at the
// trigger.
//
// With the phase in closed form the same rule is a pair of step counts.
//
// An effect whose key matches no band in the live set never appears: FindBand
// returns null and Build discards it. That is not an error, it is a scene whose
// cycling schedule has moved on. Nor does one whose trigger is past the band's
// extent, which is why the sprites that light at offset 29 are the ones whose
// events name the 31-entry band.
bool Scene::CycleOverlayVisible(const Overlay& o, std::uint64_t ms, int& frame) const {
    const cColorCycleInfo* band = nullptr;
    for (const auto& c : bands_)
        if (c.low == o.bandKey || c.high == o.bandKey) { band = &c; break; }
    if (!band || band->rate == 0) return false;

    const std::uint64_t from = setInstalledAt_ * 1000ull;
    auto steps = [&](std::uint64_t at) -> std::uint64_t {
        if (at <= from) return 0;
        return (at - from) / kFrameMs * band->rate / cColorCycleInfo::kStepThreshold;
    };
    const std::uint64_t extent = band->Extent();
    if (static_cast<std::uint64_t>(o.trigger) >= extent) return false;
    const std::uint64_t atFire = steps(o.fire * 1000ull);
    const std::uint64_t on =
        atFire + (extent + o.trigger - atFire % extent) % extent;
    const std::uint64_t now = steps(ms);
    if (now < on || now >= on + extent) return false;
    frame = static_cast<int>((now - on) * 1000 / extent);
    return true;
}

// Which point of the list a cSStar sits at for a given sprite of its ramp.
// cArtFile::LoadRandomPoint is what the engine calls; this is a fixed mix in
// its place, so a render is reproducible and the choice is still spread over
// the whole list.
std::size_t Scene::SStarPoint(const Overlay& o, int frame) const {
    std::uint32_t h = o.fire * 2654435761u + static_cast<std::uint32_t>(frame) * 40503u;
    h ^= h >> 15;
    return h % o.path.size();
}

// cSStar is idle until its next-frame time comes round, then runs the cCycOver
// state machine for one revolution of its band and steps to the next sprite.
// So sprite k is on screen for the revolution that starts at or after
// fire + k * step, and the object dies after the last one.
bool Scene::SStarVisible(const Overlay& o, std::uint64_t ms, int& frame) const {
    const cColorCycleInfo* band = nullptr;
    for (const auto& c : bands_)
        if (c.low == o.bandKey || c.high == o.bandKey) { band = &c; break; }
    if (!band || band->rate == 0) return false;

    const std::uint64_t from = setInstalledAt_ * 1000ull;
    auto steps = [&](std::uint64_t at) -> std::uint64_t {
        if (at <= from) return 0;
        return (at - from) / kFrameMs * band->rate / cColorCycleInfo::kStepThreshold;
    };
    const std::uint64_t extent = band->Extent();
    const std::uint64_t now = steps(ms);
    // With no span the event shows one sprite, the one RandomBelow picked.
    const int count = o.sstarStep ? static_cast<int>(o.frames.size()) : 1;
    for (int k = 0; k < count; ++k) {
        const std::uint64_t at =
            (o.fire + static_cast<std::uint32_t>(k) * o.sstarStep) * 1000ull;
        const std::uint64_t on = (steps(at) + extent - 1) / extent * extent;
        if (now >= on && now < on + extent) {
            frame = o.sstarStep
                        ? k
                        : static_cast<int>(SStarPoint(o, 0) % o.frames.size());
            return true;
        }
    }
    return false;
}

void Scene::Render(std::uint64_t ms, std::uint8_t* rgb) {
    const std::uint32_t t = static_cast<std::uint32_t>(ms / 1000);
    AdvanceCyclingTo(t);
    AdvancePaletteTo(t);
    cColorTable shown = pal_;
    for (const auto& c : bands_)
        shown.RotateBand(static_cast<std::int16_t>(c.low),
                         static_cast<std::int16_t>(c.high),
                         static_cast<std::int16_t>(BandPhase(c, ms)));
    Compose(ms);
    for (std::size_t i = 0; i < surface_.size(); ++i) {
        const PaletteEntry& e = shown[surface_[i]];
        rgb[i * 3] = e.r; rgb[i * 3 + 1] = e.g; rgb[i * 3 + 2] = e.b;
    }
}

// The same exposure idea on the millisecond clock, for clips fast enough that
// one engine frame every few minutes would strobe. A cycling band rotating
// several times between two output frames lands on an arbitrary phase each
// time; averaging across the interval turns that into the blur it would be if
// you watched it speeded up, rather than a flicker.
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
