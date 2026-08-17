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
//   fire time        the event's `time` field. cMonth::PumpEvents (seg15:198F)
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
//                    blues and whites everywhere else. A cColorTable is written
//                    in three places only: the loader at seg24:1C0F, the rotation
//                    at seg24:1B0F and the fader at seg8:1E8E, all reached from
//                    seg15 or seg22.
//
//   per-arm constants  each month's arm hands its new object one call, and that
//                    call carries the month's constants. tools/kinds.py lifts
//                    the whole argument list into kinds.hpp, so the star bitmap
//                    ids, the firefly sizes and rates and cSStar's point lists
//                    all come from the binary rather than from a reader.
//
//   what an effect does while it runs is read and transcribed for every class:
//   cMoon's traverse, cCloud's crossing, cStars' calendar window, cFairy's and
//   cSStar's sprite ramps, cFireFly's walk, cMovImag's quantised list walk, and
//   the cCycOver family's pacing, which ignores the scene clock and lives for
//   one revolution of the section 2 band it subscribes to. That last one needs
//   band state between frames and gets it from lw::CyclingTimeline.
//
//   cycling state    is carried, by lw::CyclingTimeline. A band belongs to the
//                    live list rather than to the set that named it, and it
//                    survives a set change untouched when its low, high and rate
//                    are unchanged, so its phase is measured from the frame it
//                    was born on. That frame is the seek, because cMonth::SeekTo
//                    reloads the list outright with every band at offset zero.
//                    See cycling.hpp.
//
//   randomness       comes from the Borland LCG the program actually uses, in
//                    the order the engine consumes it. See random.hpp and
//                    Scene::DrawRandomPoints.
//
//   The frame shape is otherwise not transcribed. cMonth::vf4 alternates a sim
//   tick (StepCycleEvents, PumpEvents, ApplyTime, update) with a paint tick
//   (StepCycling, restore, draw, blit, clear) on whether the dirty region is
//   empty, and cArt::Idle gates both on 62ms of real time. This file composes
//   the whole surface from scratch at an arbitrary t instead, which is why
//   effects here carry no state between frames. Both arms reach the band
//   advance, so the frame count is the advance count either way and the
//   alternation does not change the cycling rate.
#pragma once

#include <cstdint>
#include <vector>

#include "lw/artfile.hpp"
#include "lw/color.hpp"
#include "lw/cycling.hpp"
#include "lw/event.hpp"
#include "lw/image.hpp"
#include "lw/random.hpp"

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
// the left edge to off the top right. The spawning events are kind 38. Their
// objects are the 125x125 and 157x157 sprites. Their span runs from the evening
// to the following morning.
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

// One spawned effect. `fire` is the event's time and `end` its expiry, which
// cGraphic::Attach computes as time + arg. Every effect's Update compares that
// against the clock as a signed long.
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
    bool fireFly = false;                 // steps its path on a clock of its own
    bool walksList = false;               // cMovImag and cFairy: quantised index
    bool fairy = false;                   // paces off EngineTick, not the clock
    bool sstar = false;                   // cSStar: one sprite per band revolution
    bool randomPoint = false;             // placed by LoadRandomPointInto at spawn
    std::uint32_t sstarStep = 0;          // seconds between its sprites, 0 if untimed
    // One entry per Load this effect performs, filled from the LCG at seek time
    // in the order the engine would have drawn them. cSStar re-Loads on every
    // completed revolution of its band, so it holds one per sprite; a mode-3
    // cTOver Loads once and holds one.
    std::vector<int> points;
    int spriteChoice = 0;                 // cSStar with no span: RandomBelow(frames)
    int bandKey = -1;                     // cCycOver family: its cycling band
    int trigger = 0;                      // the band offset it lights at
    bool sky = false;                     // clipped to the month's 1bpp stencil
    std::uint16_t slot = 0;               // the cMonth field the month parks it in
    bool isList = false;                  // that field is a cList, so they pile up
    int fireFlyW = 1, fireFlyH = 1;
    int fireFlyTicks = 5;                 // cFireFly::Load's fourth argument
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

    // cMonth::SeekTo (seg15:1C30): the engine's scrub, and the only origin a
    // running scene ever has. It reloads the cycling list outright for the set in
    // force, every band at offset zero, drops every live effect, and re-spawns
    // only the events still inside their span. Rendering at a time earlier than
    // the last seek performs one.
    void SeekTo(std::uint32_t t);
    std::uint32_t SeekTime() const { return seekTime_; }

    int Width() const { return base_.Width(); }
    int Height() const { return base_.Height(); }
    std::uint32_t Span() const { return span_; }
    std::size_t OverlayCount() const { return overlays_.size(); }
    std::size_t BandCount() const { return liveBands_.size(); }
    std::size_t PaletteKeyCount() const { return keys_.size(); }
    std::size_t CycleEventCount() const { return cycleEvents_.size(); }

    // Off leaves the base bitmap under the palette and cycling paths alone, the
    // thing to look at when checking those.
    void SetOverlays(bool on) { overlaysOn_ = on; }

    // Blend between the bracketing palette keys, as cMonth::BuildPaletteForTime
    // does, or snap to the one behind.
    void SetSmoothPalette(bool on) { smoothPalette_ = on; lastMix_ = -1; }

    // Interpolate across a cycling step instead of snapping to whole entries.
    // The engine steps by whole entries; see Scene::Render.
    void SetBlendCycling(bool on) { blendCycling_ = on; }

    // DEVIATION, on by default. Where several palette keys share a time the
    // engine holds the first of them for that whole second and steps to the last
    // one only the second after, which draws September's rain sheet in the
    // stand-in white for sixteen frames. On, the step lands on the named
    // second. Identical to the engine wherever a time carries one key, which is
    // 8832 of the file's 9355. See BracketColorKeys in event.hpp.
    void SetStepAtKey(bool on) { stepAtKey_ = on; lastMix_ = -1; }
    bool StepAtKey() const { return stepAtKey_; }

    // ADDITION, off by default (1). Composes at N times the scene size with every
    // position computed at N times the precision, maps to RGB there, and box
    // downsamples. The engine's positions are integers -- cMoon interpolates its
    // arc per mille and truncates -- so at speed it stair-steps a pixel at a time
    // diagonally, and this turns that into a sub-pixel slide.
    //
    // It only reaches the effects that interpolate a position continuously,
    // which is cMoon and cCloud. cMovImag, cFairy, cFireFly and cSStar step
    // between authored points, so their motion is discrete in the data and
    // nothing here can smooth it.
    //
    // Cost is N squared on the composite and the palette map. Downsampling has
    // to happen in RGB, because averaging palette indices is meaningless.
    void SetSupersample(int n);
    int Supersample() const { return super_; }

    // ADDITION, off by default, and only meaningful with Supersample above 1.
    //
    // A box filter of exactly one output pixel has a comb-shaped response: when
    // a sprite lands pixel-aligned it returns the source colours untouched, and
    // at half-alignment every edge is a 50/50 blend. So a moving sprite pulses
    // between sharp and soft once per pixel it crosses. Raising N refines the
    // positions but not this, because the aligned case is exactly sharp by
    // construction.
    //
    // On, the downsample uses a triangular window two output pixels wide, which
    // is phase-stable: the response no longer depends on where the sprite sits.
    // The price is that it applies to the whole frame, so the static art is
    // softened as well -- the sharp state was the original art, so nothing can
    // remove the pulse without giving that up.
    void SetFeather(bool on) { feather_ = on; }
    bool Feather() const { return feather_; }

    // Renders the scene at `ms`. The cycling bands take their offset from the
    // frames elapsed since the last seek; see CyclingTimeline.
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

    // There is no cycling-rate setting, and that is not an omission. Two have
    // been tried and both were the same mistake: the band advance is one per accepted
    // frame, so a band offset is a function of the frame number and nothing
    // else. Driving it off anything but the clock desynchronises the palette
    // from the effects that live by a band offset, and an October ghost then
    // lingers for scene-minutes and drags across a palette keyframe into
    // daylight colours. A timelapse aliases the cycling because a real one
    // would; RenderAveraged turns that into the exposure it should be.

    int ActiveAt(std::uint32_t t) const;
    void DumpNear(std::uint32_t t, std::uint32_t window) const;
    // The palette as drawn, with the cycling bands rotated into it.
    const cColorTable& Palette() const { return shown_; }
    const cColorTable& BasePalette() const { return pal_; }
    const std::vector<Overlay>& Overlays() const { return overlays_; }
    const std::vector<cImage>& Images() const { return images_; }
    const std::vector<MoonEffect>& Moons() const { return moons_; }

    // The mean colour of the base bitmap under the palette timeline, one sample
    // every `stepSec` from 0 to Span(), weighted by how many pixels each palette
    // index covers. Day and night then come out of the file instead of out of a
    // curve fitted to the clock. Overlays are not in it: a cloud or a moon is a
    // few per cent of the frame and would only add noise to a background band.
    //
    // Its own scratch tables, so it does not disturb the key cache Render walks.
    std::vector<PaletteEntry> ColorCurve(std::uint32_t stepSec);
    // cMoon lives in moons_, outside the overlay list: Place returns for kinds
    // 37 and 38 because moons_ owns them and walks the month's section 4 arc.
    // Anything auditing coverage by kind has to know that or it reports them
    // missing.
    std::size_t MoonCount() const { return moons_.size(); }
    // Indices into Overlays() that the last Compose actually drew.
    const std::vector<std::size_t>& Drawn() const { return drawn_; }
    // The live cycling list as of the last Render.
    const std::vector<const BandLife*>& Bands() const { return liveBands_; }
    const CyclingTimeline& Cycling() const { return cycling_; }
    int ActiveSet() const { return activeSet_; }
    // The month's +0x44 over time, for checking cFairy against the binary.
    std::size_t StencilTimelineSize() const { return stencilTimeline_.size(); }
    std::vector<std::pair<std::uint64_t, std::uint16_t>> StencilTimeline() const {
        std::vector<std::pair<std::uint64_t, std::uint16_t>> out;
        for (const auto& s : stencilTimeline_)
            out.emplace_back(s.first, stencilCache_[s.second].first);
        return out;
    }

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

    // cFireFly::Update (seg10:0F8C) holds a deadline at +0x24 and a point index
    // at +0x22. It returns immediately while EngineTick is short of the
    // deadline; otherwise it moves to the next point and sets the deadline to
    // EngineTick() + ticks, re-based on the tick it actually saw rather than on
    // the one it was aiming for. It ignores the expiry at +0x10 and dies when it
    // runs off the end of its point list.
    //
    // Update is called from the month's vf10, which is on the simulation arm of
    // cMonth::vf4, so the deadline is only ever tested on a simulation frame,
    // and those alternate with paint frames whenever anything damaged the last
    // one. The grid is 124ms, and that is derived rather than assumed:
    //
    //   April, May and June pass 5 ticks, 80ms. Measured, nothing else is live
    //   alongside those fireflies, so the firefly is the only thing damaging --
    //   and it damages on every move (MarkBlitDirty at 0x11A9), which forces the
    //   next frame to be a paint and puts the next simulation frame 124ms out.
    //   By then 7 ticks have passed against a deadline of 5, so it moves again.
    //   A 62ms grid survives only until the first move, which breaks it.
    //
    //   September passes 20 ticks, 320ms, and moves on some simulation frames
    //   and not others. Either grid gives the same answer for the quiet frames:
    //   from a move at T the candidates are T+124, +186, +248, +310, +372 at
    //   62ms and T+124, +248, +372 at 124ms, and the first at or past T+320 is
    //   T+372 either way.
    //
    // The original's real frame rate stays undetermined: on a machine that could
    // not hold 62ms the fireflies crawled. No rate here is a property of the
    // data.
    static constexpr std::uint64_t kSimTickMs = 2 * kFrameMs;
    static constexpr std::uint64_t kEngineTickMs = 16;   // GetTickCount() >> 4

    // The point index at `ms`, or -1 once it has run off the end of its list.
    int FireFlyStep(const Overlay& o, std::uint64_t ms) const;

    static int SceneDayOfMonth(std::uint32_t t) {
        return static_cast<int>(t / kDay) + 1;
    }

private:
    void Compose(std::uint64_t ms);
    void AdvancePaletteTo(std::uint32_t t);

    static std::uint64_t FrameOf(std::uint64_t ms) { return ms / kFrameMs; }
    // cMonth+0x44 as of `ms`. It is fixed for ten months, and in April and June
    // cFairy swaps it for a stage stencil, so there it is a function of the
    // clock. An entry with no image is April's unmasked case, which is why this
    // walks to the last entry rather than to the last one that has an image.
    const cImage* Sky(bool on, std::uint64_t ms) const {
        if (!on) return nullptr;
        const cImage* m = &skyMask_;
        for (const auto& s : stencilTimeline_) {
            if (s.first > ms) break;
            m = &stencilCache_[s.second].second;
        }
        return m->Width() ? m : nullptr;
    }
    // The window a cCycOver-family effect is on screen for, in frames: it turns
    // on when its band's offset first reaches its trigger at or after it spawns
    // and dies one whole revolution later.
    bool CycleWindow(const Overlay& o, std::uint64_t fireFrame, int trigger,
                     std::uint64_t& on, std::uint64_t& off) const;
    bool LiveSinceSeek(const Overlay& o) const;
    bool CycleOverlayVisible(const Overlay& o, int& frame) const;
    bool SStarVisible(const Overlay& o, int& frame) const;
    // Every draw the run makes, in the order the engine makes them, assigned
    // from a generator seeded the way a freshly launched process is.
    void DrawRandomPoints();
    void LoadKeyPalette(const ColorKey& key, cColorTable& dst);
    void Place(Overlay& o, const ArtEvent& e, int month);

    cArtFile* art_ = nullptr;
    cImage base_;
    cImage skyMask_;
    std::vector<std::pair<std::uint16_t, cImage>> stencilCache_;
    std::vector<std::pair<std::uint64_t, std::size_t>> stencilTimeline_;
    std::vector<cImage> images_;
    std::vector<std::uint16_t> imageIds_;
    std::vector<Overlay> overlays_;
    std::vector<std::size_t> drawn_;
    std::vector<MoonEffect> moons_;
    std::vector<ColorKey> keys_;
    std::vector<CycleEvent> cycleEvents_;
    CyclingTimeline cycling_;
    std::vector<const BandLife*> liveBands_;
    std::vector<std::pair<std::uint16_t, std::vector<PaletteEntry>>> palCache_;
    std::vector<std::uint32_t> accum_;
    std::vector<std::uint8_t> baseSurface_;   // decoded once, never changes
    std::vector<std::uint8_t> baseSuper_;     // and nearest-upscaled by super_
    std::vector<std::uint8_t> surface_;
    int super_ = 1;
    bool feather_ = false;
    std::vector<int> tent_;

    // cMonth+0x58 and +0x60 with their cache keys at +0x5C and +0x64, the last
    // mix at +0x68, and the table the blend lands in at +0x04.
    cColorTable pal_;
    cColorTable shown_;
    cColorTable tableA_, tableB_;
    std::size_t prevKey_ = static_cast<std::size_t>(-1);
    std::size_t nextKey_ = static_cast<std::size_t>(-1);
    int lastMix_ = -1;
    int activeSet_ = -1;
    Lcg rng_;
    std::uint64_t frame_ = 0;
    std::uint32_t seekTime_ = 0;
    int month_ = 1;
    std::uint8_t fireFlyIndex_ = 0;
    bool overlaysOn_ = true;
    bool smoothPalette_ = true;
    // Off here and on in the viewer. It is a departure from the engine -- the
    // engine steps a band by whole entries -- so the renderers, whose output is
    // the evidence, do not take it unless asked.
    bool blendCycling_ = false;
    bool stepAtKey_ = true;
    std::uint32_t span_ = 0;

    const std::vector<PaletteEntry>* PaletteFor(std::uint16_t id);
    cImage StencilFor(std::uint16_t id);
    int ImageFor(std::uint16_t id);
    bool PointFor(std::uint16_t id, std::int16_t& x, std::int16_t& y);
    std::vector<std::pair<std::int16_t, std::int16_t>> PathFor(std::uint16_t id);
};

}  // namespace lw
