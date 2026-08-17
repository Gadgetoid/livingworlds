// Scene composition: the base bitmap, the palette timeline, the cycling bands
// and the event-driven overlays, assembled for a given scene time.
//
// What is transcribed and what is not:
//
//   base bitmap      section 0 id month*1000, cImage, read from seg3:0721
//   palette timeline section 3, transcribed from seg15:1140 through the loader
//                    at seg18:1673. A bracketing pair of keys is loaded into
//                    two tables and blended by how far `t` has travelled
//                    between their times; a key may itself name two palettes
//                    and a fixed mix.
//   cycling          section 7 schedules which section 2 set of bands is live,
//                    read from seg22:0A10 and seg15:1F5C; the bands themselves
//                    are advanced by cColorCycleInfo::Advance
//   overlay bitmap   the event's obj, a section 0 id
//   overlay position section 8, one (i16 x, i16 y) per object id. cCloud is the
//                    exception: cCloud::Load calls cPoint::Set(pt, 0, param), so
//                    the event's param is the cloud's y outright, not an id.
//   overlay paths    section 4, a count then (i16 x, i16 y) points. Which field
//                    names the list is per class, not per month: cFireFly::Load
//                    (seg10:0E68) reads the obj, cMovImag::Load (seg16:1236) and
//                    cFairy read the param. Every kind 1 event in April, May,
//                    June and September has param 0xFFFF and an obj that
//                    resolves in section 4 and not in section 0.
//
//   fire time        the event's own `time`. cMonth::PumpEvents (seg15:198F)
//                    walks the section 6 list in order against the scene clock
//                    and stops at the first event that has not started.
//   overlay lifetime  `time + arg`, computed by cGraphic::Attach (seg10:15C5)
//                    into the effect at binary +0x10 and compared against the
//                    clock by each effect's Update as a signed long. An event
//                    whose arg is zero is instantaneous, and PumpEvents only
//                    spawns one if it reaches it within twenty seconds, so
//                    joining a scene mid-timeline does not fire every past
//                    flash at once. An event whose arg is negative expires
//                    before it starts and never runs at all.
//   which effect      each month's vf8 switches on the event kind, one arm per
//                    effect class. `tools/kinds.py` extracts the twelve tables
//                    from the binary; every kind that occurs in a month's
//                    section 6 record is handled by that month's vf8, and every
//                    arm is reached by some event, for all twelve.
//
//   overlay colours come from the month's palettes like everything else. The
//                    slots an effect uses are only placeholders in the palettes
//                    for the times that effect cannot be running: January's
//                    moon band at 160 to 175 is (255,0,239) in palettes 1011 to
//                    1018, which are the mid-morning ones, and a real ramp of
//                    blues and whites everywhere else. Nothing outside seg15
//                    and seg22 writes a cColorTable: the only writers are the
//                    loader at seg24:1C0F, the rotation at seg24:1B0F and the
//                    fader at seg8:1E8E.
//
//   per-arm constants  each month's arm hands its new object one call, and that
//                    call carries the month's constants. tools/kinds.py lifts
//                    the whole argument list into kinds.hpp, so the star bitmap
//                    ids, the firefly sizes and rates and cSStar's point lists
//                    all come from the binary rather than from a reader.
//
//   what an effect does while it runs is now read for every class, and
//   transcribed for most. Done: cMoon's traverse, cCloud's crossing, cStars'
//   calendar window, cFairy's and cSStar's sprite ramps, cFireFly's walk,
//   cMovImag's quantised list walk. What is NOT transcribed is the pacing of
//   the cCycOver family (cSStar, cFirewrk, cCycNM): they ignore the scene clock
//   and live for exactly one revolution of the section 2 band they subscribe
//   to, which needs band state this file does not carry between frames.
//
//   The frame shape is also not transcribed. cMonth::vf4 alternates a sim tick
//   (StepCycleEvents, PumpEvents, ApplyTime, update) with a paint tick
//   (StepCycling, restore, draw, blit, clear) on whether the dirty region is
//   empty, and cArt::Idle gates both on 62ms of real time. This file composes
//   the whole surface from scratch at an arbitrary t instead, which is why
//   effects here carry no state between frames.
#pragma once

#include <cstdint>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/event.hpp"
#include "lw/image.hpp"

namespace lw {

// cMoon, transcribed from seg16:0572 / seg16:07B7 / seg16:0A83.
//
//   cGraphic::Attach (seg10:15C5) stores the art file at +0x04, the scene at
//   +0x08 and the spawning event at +0x0C.
//   cMoon::Load takes a section 4 point list id and loads the bitmap named by
//   the event's obj. Point 0 is the origin, point 1 the target.
//   cMoon::Update is a per-mille traverse:
//       p = Progress(event.time, now, span)
//       pos = origin + (target - origin) * p / 1000
//   cMoon::Draw restores the background, then blits the sprite through a mask.
//
// In January the point list is 1200, [(-54,230), (252,-56)], an arc from below
// the left edge to off the top right. The spawning events are kind 38, whose
// objects are the 125x125 and 157x157 sprites, and whose span runs from the
// evening to the following morning.
struct MoonEffect {
    std::uint32_t start = 0;
    std::uint32_t end = 0;
    int image = -1;
    std::int16_t x0 = 0, y0 = 0, x1 = 0, y1 = 0;

    int Progress(std::uint32_t t) const {            // seg15:185E, per mille
        if (t <= start || end <= start) return 0;
        if (t >= end) return 1000;
        return static_cast<int>((static_cast<std::uint64_t>(t - start) * 1000) /
                                (end - start));
    }
};

// One spawned effect. `fire` is the event's own time and `end` its expiry,
// which cGraphic::Attach computes as time + arg and every effect's Update
// compares against the clock as a signed long.
struct Overlay {
    std::uint32_t fire = 0;
    std::int32_t end = 0;
    std::uint16_t kind = 0;
    std::uint16_t obj = 0;
    std::uint16_t param = 0;
    std::int16_t x = 0;
    std::int16_t y = 0;
    bool placed = false;
    bool instant = false;                 // arg == 0
    bool scrolls = false;                 // cCloud: crosses the scene sideways
    bool stars = false;                   // cStars: a window onto the star field
    bool fireFly = false;                 // steps its path on its own clock
    bool walksList = false;               // cMovImag and cFairy: quantised index
    bool sstar = false;                   // cSStar: one sprite per band revolution
    std::uint32_t sstarStep = 0;          // seconds between its sprites, 0 if untimed
    int bandKey = -1;                     // cCycOver family: its cycling band
    int trigger = 0;                      // the band offset it lights at
    bool sky = false;                     // clipped to the month's 1bpp stencil
    std::uint16_t slot = 0;               // the cMonth field the month parks it in
    bool isList = false;                  // that field is a cList, so they pile up
    int fireFlyIndex = 0;                 // cFireFly::Load's first argument
    int fireFlyW = 1, fireFlyH = 1;
    unsigned fireFlyStepMs = 80;
    int image = -1;                       // index into Scene::images
    std::vector<int> frames;              // cFairy's sprite ramp, if it has one
    std::vector<std::pair<std::int16_t, std::int16_t>> path;

    bool LiveAt(std::uint32_t t) const {
        if (fire > t) return false;
        const std::int32_t n = static_cast<std::int32_t>(t);
        if (end >= n) return true;
        return instant && n - static_cast<std::int32_t>(fire) < ArtEvent::kCatchUp;
    }
    std::uint32_t Span() const {
        return end > static_cast<std::int32_t>(fire)
                   ? static_cast<std::uint32_t>(end) - fire : 0;
    }
    std::uint64_t EndMs() const {
        return end > 0 ? static_cast<std::uint64_t>(end) * 1000 : 0;
    }
};

class Scene {
public:
    bool Load(cArtFile& art, int month);

    int Width() const { return base_.Width(); }
    int Height() const { return base_.Height(); }
    std::uint32_t Span() const { return span_; }
    std::size_t OverlayCount() const { return overlays_.size(); }
    std::size_t BandCount() const { return bands_.size(); }
    std::size_t PaletteKeyCount() const { return keys_.size(); }
    std::size_t CycleEventCount() const { return cycleEvents_.size(); }

    // The overlay layer is the inferred part of this file. Turning it off
    // leaves the base bitmap under the transcribed palette and cycling paths,
    // which is what to look at when checking those against the original.
    void SetOverlays(bool on) { overlaysOn_ = on; }

    // Renders the scene at `t`. The cycling bands take their phase from `t`
    // as well: see Scene::BandPhase.
    void Render(std::uint64_t ms, std::uint8_t* rgb);

    // cArt::Idle (seg23:103B) accepts a frame every 62ms of real time, and
    // scene time runs at 1.0x real time.
    static constexpr unsigned kFrameMs = 62;

    // Timelapse frame covering [t, t + span): renders `samples` sub-frames and
    // averages them. Without this a one-second lightning flash sampled once per
    // five minutes either disappears or lands at full strength on a single
    // frame, and a ninety-second cloud strobes on for exactly one frame. The
    // engine ran continuously; a timelapse frame is an exposure, not an instant.
    void RenderAveraged(std::uint32_t t, std::uint32_t span, int samples,
                        std::uint8_t* rgb);
    void RenderAveragedMs(std::uint64_t ms, std::uint64_t span, int samples,
                          std::uint8_t* rgb);

    // Seconds are what the .ART authors, milliseconds are what the engine
    // runs on. Rendering on whole seconds pinned every effect to one engine
    // frame per second whatever the clip's frame rate was.
    void RenderSecond(std::uint32_t t, std::uint8_t* rgb) {
        Render(static_cast<std::uint64_t>(t) * 1000, rgb);
    }

    int ActiveAt(std::uint32_t t) const;
    void DumpNear(std::uint32_t t, std::uint32_t window) const;
    const cColorTable& Palette() const { return pal_; }

    // The scene clock is seconds since 00:00 on day 1 of the month.
    //
    // cMonth::vf4 (seg15:0D38) is the per-frame tick, and it takes its time
    // from seg25:0870, which is SceneTimeOfDay + (SceneDayOfMonth - 1) * 86400.
    // That one value drives all four steps in the frame: StepCycleEvents,
    // PumpEvents, ApplyTime and the effect update. Sections 3, 6 and 7 are all
    // authored on it.
    //
    // cMonth::SetTime (seg15:0FD9, vf5) does use a seconds-of-day value, from
    // seg25:051D. It is the setter the preferences dialog drives, not the
    // running path, and reading it as the running path is a mistake this file
    // made once: it makes every day of the month render as day 1.
    static constexpr std::uint32_t kDay = 86400;

    // Section 0 ids for the star field, literals in each month's cStars arm.
    static constexpr std::uint16_t kStarsTall = 154;   // the kind 5 months
    static constexpr std::uint16_t kStarsWide = 158;   // the kind 31 months

    // cFairy's sprite ramp, from cFairy::Move (seg9:03E0).
    static constexpr std::uint16_t kFairyForward = 309;
    static constexpr std::uint16_t kFairyBackward = 310;
    static constexpr std::uint16_t kFairyFirst = 300;
    static constexpr int kFairyFrames = 9;

    // cFireFly moves one point per five engine ticks, and an engine tick is
    // GetTickCount() >> 4. It ignores the expiry at +0x10 entirely and dies
    // when it runs off the end of its point list.
    static constexpr unsigned kFireFlyStepMs = 5 * 16;

    static int SceneDayOfMonth(std::uint32_t t) {
        return static_cast<int>(t / kDay) + 1;
    }

private:
    void Compose(std::uint64_t ms);
    void AdvancePaletteTo(std::uint32_t t);
    void AdvanceCyclingTo(std::uint32_t t);
    std::uint16_t BandPhase(const cColorCycleInfo& band, std::uint64_t ms) const;
    // cMonth+0x44 as of `t`. It is fixed for ten months, and in April and June
    // cFairy::Load swaps it for a stage stencil as the fairy progresses, so
    // there it is a function of the clock.
    const cImage* Sky(bool on, std::uint32_t t) const {
        if (!on) return nullptr;
        const cImage* m = &skyMask_;
        for (const auto& s : stencilTimeline_) {
            if (s.first > t) break;
            m = &stencilCache_[s.second].second;
        }
        return m->Width() ? m : nullptr;
    }
    bool CycleOverlayVisible(const Overlay& o, std::uint64_t ms, int& frame) const;
    bool SStarVisible(const Overlay& o, std::uint64_t ms, int& frame) const;
    std::size_t SStarPoint(const Overlay& o, int frame) const;
    void LoadKeyPalette(const ColorKey& key, cColorTable& dst);
    void Place(Overlay& o, const ArtEvent& e, int month);

    cArtFile* art_ = nullptr;
    cImage base_;
    cImage skyMask_;
    std::vector<std::pair<std::uint16_t, cImage>> stencilCache_;
    std::vector<std::pair<std::uint32_t, std::size_t>> stencilTimeline_;
    std::vector<cImage> images_;
    std::vector<std::uint16_t> imageIds_;
    std::vector<Overlay> overlays_;
    std::vector<MoonEffect> moons_;
    std::vector<ColorKey> keys_;
    std::vector<CycleEvent> cycleEvents_;
    std::vector<cColorCycleInfo> bands_;
    std::vector<std::pair<std::uint16_t, std::vector<PaletteEntry>>> palCache_;
    std::vector<std::uint32_t> accum_;
    std::vector<std::uint8_t> baseSurface_;   // decoded once, never changes
    std::vector<std::uint8_t> surface_;

    // cMonth+0x58 and +0x60 with their cache keys at +0x5C and +0x64, the last
    // mix at +0x68, and the table the blend lands in at +0x04.
    cColorTable pal_;
    cColorTable tableA_, tableB_;
    std::size_t prevKey_ = static_cast<std::size_t>(-1);
    std::size_t nextKey_ = static_cast<std::size_t>(-1);
    int lastMix_ = -1;
    int activeSet_ = -1;
    std::uint32_t setInstalledAt_ = 0;
    int month_ = 1;
    std::uint8_t fireFlyIndex_ = 0;
    bool overlaysOn_ = true;
    std::uint32_t span_ = 0;

    const std::vector<PaletteEntry>* PaletteFor(std::uint16_t id);
    cImage StencilFor(std::uint16_t id);
    int ImageFor(std::uint16_t id);
    bool PointFor(std::uint16_t id, std::int16_t& x, std::int16_t& y);
    std::vector<std::pair<std::int16_t, std::int16_t>> PathFor(std::uint16_t id);
};

}  // namespace lw
