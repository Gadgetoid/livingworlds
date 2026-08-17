# What reading the binary turned up

A log of what reading the binary settled, in the order it was settled. The
reference it corrects is [PORT.md](PORT.md), [FORMAT.md](FORMAT.md) and
[SCENE.md](SCENE.md).

## The star field is sized to its travel

`cStars::Load` (`seg20:0776`) takes the star bitmap as a literal from the month's
arm, not from the event: 154 for the kind 5 months and 158 for the kind 31 ones.
January's twenty-four kind 5 events all carry `obj = 0xFFFF`, so the bitmap could
never have come from the event, which is the cross-check that settles it.

It allocates a scratch the size of the month's backdrop and offsets the source
rectangle into the star bitmap through `cRect::Offset` (`seg18:1BF8`) by

    dx = SceneDayOfMonth * 295 / 31        dy = SceneMonth * 26 / 12

The two constants are not arbitrary. The star bitmaps are 640x480 against a
345x454 backdrop, so the horizontal slack is 640 - 345 = **295** and the vertical
slack is 480 - 454 = **26**. The offsets sweep exactly the travel the bitmap
allows and no further: the constellations cross the full width of the spare
image over a month and its full height over a year.

Composing that window at the origin is the same as drawing the star bitmap at
`(-dx, -dy)` and clipping, which the port does.

`cStars::vf5` is the same routine again with the same constants, confirmed and not
than assumed. It is filtered to phases 1 and 2, and `cTDiss::Spawn`'s dead-store
pair leaves the phase at 3 for its whole life, so it never runs.

## Two clocks, and neither is the one the port was looking for

The scene clock advances at exactly 1.0x wall-clock. `cTime` is a signed long at
`+4` holding a second offset from the real system clock, and nothing anywhere
multiplies or accumulates it; every accessor is `unixtodos(dostounix(now) +
offset)`. What the original varies is the origin, through `cTime::SetTo`
(`seg25:0794`), which recomputes the offset so that "now" reads as a requested
month, day and time. There is no scene-seconds-per-real-second constant to find.

The frame rate runs on a separate clock from `EngineTick`. `cArt::Idle`
(`seg23:103B`) calls `MMSYSTEM.timeGetTime`, subtracts the last accepted frame's
stamp from `DS:0x8A82`, and returns unless `cmp ax, 0x3e` passes: **62 ms**.
`EngineTick` (`seg25:04C7`) is `GetTickCount() >> 4`, so 16 ms, and it paces
`cFireFly` and the cycling interval -- but the cycling interval is a literal 1
tick, so the 62 ms gate is what actually limits band rotation.

The binary sets no frame timer. The single `SetTimer` belongs to the
preferences dialog; the engine is driven from a `PeekMessage` idle loop.

## Fireflies carry no bitmap

`cFireFly::Load` builds the inherited cImage as a w by h 8bpp scratch and never
loads anything into it. Each step restores the pixels it saved at the previous
point, saves the ones under the new point, and fills the rectangle. The sizes are
1x1, except May's 1x2.

`FillImageRect` (`seg3:0000`) fills with `CreateSolidBrush(0x00FF0000)`. The two
pushes are `push 0xff; push 0`, high word first, so the COLORREF is `0x00FF0000`
with a zero high byte: a plain RGB blue, not a `PALETTEINDEX`. The colour byte
each month passes to Load -- 0x88, 0x98, 0xBE, 0xE8 -- is stored at `+0x28` and
never read by anything.

What that blue resolves to on an indexed surface is a GDI nearest-match against
the realised palette, and that match is the one part of this the port derives
and never reads. It picks the nearest palette entry to (0,0,255) each frame.

A firefly ignores the expiry at `+0x10` entirely and dies when it runs off the
end of its point list, one point per five engine ticks, so 80ms per point. That
is why the negative-arg rule does not reach kind 1: 1464 of June's 1934 firefly
events have a negative arg and every one of them runs in full.

## The placement gate was hiding two classes

The old gate required an overlay to have resolved a section 0 bitmap and to be no
larger than the scene. Both tests are wrong for classes that were unread when it
was written. cFireFly resolves no bitmap because it has none, and the star field
is 640x480 against a 345x454 backdrop precisely so that it can be clipped. Both
were being dropped before they reached the frame.

Verifying the star field needed care, because the palette timeline also differs
from day to day, so a plain frame difference proves nothing. Differencing each
time against the same time with overlays off isolates the overlay layer; the
correlation between day 1 and day 2 at the same clock time then peaks at a shift
of exactly +10px, which is `2 * 295 / 31 - 1 * 295 / 31`. That is a prediction
confirmed rather than a change observed.

## How a travelling sprite walks its list

`cMovImag::Move` (`seg16:1315`) does not interpolate between points. It takes the
per-mille progress and quantises straight to an index:

    p     = Progress(spawn, EngineTick(), expiry)
    index = p * count / 1001

The divisor is `0x3E9`, pushed as a literal at `seg16:1372`, and the odd 1001 is
what keeps the index inside the list without a clamp: a progress of 1000 lands on
`count - 1`. `cFairy::Move` divides its sprite ramp by the same 1001, which is
the cross-check that the constant is authored.

Two guards sit in front of it. `+0x24` holds the last per-mille value and `+0x26`
the last index. Move returns early if either is unchanged, so the point list is
only re-read when the index moves.

The rect is then **centred** on the point (`cRect::CentreOnPoint`, `seg16:140C`),
where this port drew from the corner. That is the same centring `cCycOver::Build`
does, and between them it covers August's 8432 events, June's fairies and July's
fireworks.

`cTOver`'s mode 3 paths are a different class whose walk has not been read,
so those stay on the port's constant-speed interpolation, which is a display
choice, not a transcription, and is marked as such in the source.

## The month's constants now come out of the binary

`tools/kinds.py` used to lift only `cTOver::Load`'s placement mode. Every arm
hands its new object to exactly one call and that call is where the month's
constants live, so the tool decodes the full argument list for every arm through
capstone, not a byte pattern, following the closing jump for the
arms that share a tail. `kinds.hpp` carries two more columns: the routine and its
arguments.

What that yields, none of it typed in by hand:

    cStars      cTDiss::Spawn(154, now, 3, 3)     kind 5 months
                cTDiss::Spawn(158, now, 3, 3)     kind 31 months
    cSStar      cSStar::Spawn(1150, 7, 1150, 192)     January
                cSStar::Spawn(2150, 6, 2150, 176)     February
                cSStar::Spawn(3150, 8, 3150, 118)     March
                cSStar::Spawn(7150, 10, 7150, 133)    July
                cSStar::Spawn(9150, 10, 9150, 191)    September
                cSStar::Spawn(10150, 7, 10150, 176)   October
                cSStar::Spawn(11150, 8, 11150, 176)   November
    cFireFly    cFireFly::Load(136, 1, 1, 5)      April
                cFireFly::Load(152, 1, 2, 5)      May
                cFireFly::Load(190, 1, 1, 5)      June
                cFireFly::Load(232, 1, 1, 20)     September
    cFirewrk    cFirewrk::Load(ev+0x0E, ev+0x0E, ev+0x10)
    cCycNM      cCycOver::Load(ev+0x0E, ev+0x0E, 176)

The seven cSStar band keys are 192, 176, 118, 133, 191, 176 and 176, which is the
same list an earlier pass recovered by reading `cSStar::Load` directly. Two
independent routes to the same seven numbers is the check that the extraction is
sound.

`cSStar`'s first and third arguments are the same number in every month, but they
name records in different sections: section 0 for the sprite base and section 4
for the point list. That is the same idiom July's `cFirewrk` arm uses when it
passes `event.obj` twice.

The existing `mode` and `placedBy` columns are byte-identical across all 78 rows
after the rewrite, which keeps `lw_check`'s cross-check meaningful. One
thing the rewrite exposed: the call is `Load(id, mode)`, so the mode is the
*second* argument. The old byte-pattern decoder read the pushes in the order they
were emitted and happened to land on the right pair anyway.

## The paint tick maps coordinates once

`cMonth::Render` (`seg15:0C91`) is four steps: restore the backdrop, run the
month's draw list, **offset the dirty region by the destination rect's origin**,
present, then clear the region unconditionally. Its only caller is
`cMonth::vf4`.

The offset is the part worth having. Effects mark damage in backdrop-image
coordinates, and that single `cRgn::Offset` is where those become window
coordinates, once, immediately before the blit. A port that keeps one coordinate
space throughout has nothing to do here, but a port that mixes them has exactly
one place to get it right.

`cColorCycleInfo`'s destructor walks its listener list and calls slot 8 on each,
which is `cCycOver::OnCycleGone`. It nulls `+0x1C`/`+0x1E` and returns. So
retiring a band is a weak back-pointer going null: the effect notices on its next
Step and stops there, with no ownership and no death signal involved.

## The cycling rate is not a setting, it is arithmetic

`cColorCycleInfo::Advance` (`seg22:0F75`) adds `rate` to an accumulator once per
call and steps the band by one whenever it reaches `0x1333`, subtracting it. One
call happens per accepted frame; `cArt::Idle` accepts a frame every 62ms of real
time; and the scene clock runs at 1.0x real time. Those three facts together make
every part of it a function of the clock:

    frames = (t - born) * 1000 / 62
    phase  = (frames * rate / 0x1333) mod extent

January's set 1000 at 22:00 gives 10.8 steps per second on its rate 3300 band,
against 16.1 for a rate 4914 band, which is the figure an independent read of the
accumulator produced.

### 62ms, not 124ms

`cMonth::vf4` (`seg15:0D38`) branches on `cRgn::IsEmpty` (`seg25:041B`), not on
elapsed time. An empty damage region runs the simulation arm; a non-empty one
runs the paint arm and clears the region. So a scene whose effects damage
something every tick does alternate, and the question was whether the band
advance sits on one arm or both.

It sits on both, and by two different routes:

- the paint arm calls `cMonth::StepCycling` (`seg15:200F`), which is
  `cColorCycleList::Tick`;
- the simulation arm calls `cMonth::ApplyTime`, and **both** of its outcomes
  advance. When the palette mix is unchanged it falls through to `StepCycling`
  (`seg15:1F10`); when it has moved it calls `cColorCycleList::ApplyTo`
  (`seg22:13C1`), which advances every band itself before re-rotating them into
  the freshly built table.

Both routes share one gate, at `cColorCycleList+0x08`, and it is
`EngineTick() + 1`. `EngineTick` (`seg25:04C7`) is `GetTickCount() >> 4`, so the
gate is 16ms against a 62ms frame and never binds. **One advance per accepted
frame, unconditionally.** The divisor is 62.

### The origin is the band, not the set

The number that was wrong was not the divisor, it was `installed`.

`cColorCycleList::Install` (`seg22:18CC`) does not replace the live list. It
parks the new set at +0x0C and lets `StepInstall` (`seg22:19AA`) migrate towards
it one step per `Tick`, in three phases: mark every live band that is not in the
new set with `WatchForWrap` so `Advance` stops it at its next return to offset
zero; wait for all the marks to clear, removing each band as it stops; then
append every band of the new set that is not already live, at offset zero.

`cColorCycleInfo::SameBand` (`seg22:0FFB`) compares low, high **and** rate. So a
band whose three words are unchanged across a set change is never touched, and
carries its offset and its accumulator straight through.

That is most of them. January's schedule crosses 254 entries and produces 360
band lives. Its 140-143 rate 1689 band is born at scene time zero and lives one
continuous stretch of 483,883 frames, eight and a quarter hours, across six
set changes. Measuring its phase from the current set's install restarted it at
each of them. Every reader of a band offset was wrong with it, because the
cCycOver family is *defined* by the offset: October's ghosts, July's fireworks
and February's twinkles all came up at moments the engine never put them at.

`lw::CyclingTimeline` runs that state machine and records each band's birth, stop
and removal frame, so the phase is a closed form of the frame number and
`FindBandByEndpoint` becomes a question about the frame the effect spawned on,
not about now, and that is the question the engine asks.

### The origin is the seek, not the month

Running the state machine from the *month's* zero was still wrong, and this is
the defect behind an October ghost coming up at a moment that depends on where
the scrub came from.

`cMonth::SeekTo` (`seg15:1C30`) runs whenever the scene opens (`cMonth::Start`,
`seg15:0C17`), the month changes (`seg10:08D5`) or the time is set from the
dialog (`seg10:0986`). Its cycling step is not `Install`:

```
set = cCycleEventList::SetAt(schedule, now)          ; seg22:0AF4
cArtFile::LoadCycleList(art, set, list)              ; seg24:170C
```

and `LoadCycleList` is `cColorCycleList::LoadFromStream` (`seg22:17A1`), which
opens with `cList::Clear` and then constructs one fresh `cColorCycleInfo` per
band of the set. Offset zero, accumulator zero, nothing migrated, nothing
survives. Only the schedule entries the clock passes **after** the seek go
through `Install`, from `cMonth::StepCycleEvents` (`seg15:1F5C`).

So the running engine has exactly one origin for a band offset and it is the last
seek. Building from the month's zero instead makes the offset a function of every
set change since the 1st: a state the engine is never in, and one that cannot be
reasoned about from the moment on screen. Seeking to 21:45:00 on the 31st of
October and seeking to 21:44:50 now differ by the ten seconds they should, and
the 21:45:10 ghost lights on the first wrap of band 176-199 at or after it
spawns: 13.64s after the first seek, 20.46s after the second, one full 6.82s
revolution either way.

`cCycleEventList::SetAt` had a transcription defect too. The walk keeps
the last entry at or before `t`, and when there is none it falls through to the
entry it stopped on (`seg22:0B62`), so a time before the first schedule entry
gets the *first* set and not "no set". The port returned 0xFFFF and installed
nothing.

The event half of `SeekTo` is a gate, not a pump. It drops every live
effect through `vtable[+0x24]`, then walks the event list re-spawning each one
whose `ev.time + ev.arg > now` (`seg15:1D91`) and stopping at the first event
later than `now`, which is left for the pump to take up. There is no twenty-second
catch-up arm on this path, unlike `PumpEvents`, so an instantaneous event is
never brought back by a seek: seek past a firefly's walk or a ghost's flash and
it is gone.

One detail is read and not modelled. `StepInstall` runs from `Tick` and not from
`ApplyTo`, so an install stalls for one frame each time the palette mix moves.
That shifts a birth frame by a few frames out of the fifty or so an install
takes, which is under one step of any band's rotation.

A band can also be left marked by an install that a later one cancels, because
nothing clears +0x0E. It then dies at its next wrap even though the set that
replaced it would have kept it. That is what the code does and the timeline
reproduces it.

## cFireFly is blue, and the colour the month passes is dead

`cFireFly::Load` takes `(colour, width, height, ticks)` and stores the colour at
+0x28. `cFireFly::Update` hands it to `FillImageRect`, and `FillImageRect`
(`seg3:0000`) never reads it: the function touches only `[bp+6]`, the
surface, and `[bp+0xa]`, the rect. It fills with a fixed
`CreateSolidBrush(0x00FF0000)`, a pure blue COLORREF.

So the four authored values -- 136, 152, 190 and 232 -- are dead. They are
exactly the kind of constant that looks like a reading without being one. This
port used them for one pass on the grounds that 152 in May is a warm lamp white,
which reads like the artist's intent. The code does something else.

Where the blue lands is not chance either. **Index 241 is (0,0,212) in all 742
palettes in the file and index 240 is (70,0,165) in all of them**, where index 200
takes 200 different values across the same set. The top of the palette is a fixed
block, and 241 is the slot a hard-coded `RGB(0,0,255)` matches. Measured on the
composed frame, May's night watchman draws its 1x2 rectangle in exactly
(0,0,212).

The two calls around the fill are a dead end worth recording so nobody chases
them again. `FillImageRect` sets a DIB colour table from `DS:0x93D0` before the
`FillRect` and restores an identity table after, but the DIB it sets is the
global scratch at `[0x97D6]`, not the bitmap selected into the memory DC; and
`DS:0x93D0` is 256 zeroed RGBQUADs in the image, because its only writer,
`BuildDefaultPaletteUnused` (`seg4:09CA`), is never called.

## cFireFly's pacing is a deadline, not a rate

`cFireFly::Update` (`seg10:0F8C`) holds a point index at +0x22 and a deadline at
+0x24:

```
if (EngineTick() < deadline) return alive          // 0x0FDE
restore the pixels saved at the last point         // 0x10DF, skipped on the first
save the pixels under point[i], fill the rect      // 0x1127, 0x1163
if (++i >= count) { restore, delete the list, die }  // 0x124D
deadline = EngineTick() + ticks                    // 0x1315
```

Two things follow. It never reads the expiry at +0x10, so it lives exactly as
long as its point list; and the deadline is re-based on the tick it actually saw
rather than the one it was aiming for, so there is no closed form and the list has
to be walked.

`Update` is called from the month's `vf10`, which is on the simulation arm of
`cMonth::vf4`, so the deadline is only tested on a simulation frame. Those
alternate with paint frames whenever anything damaged the last one, which in all
four firefly months is every frame. The grid is 124ms. April, May and June pass
5 ticks, 80ms, which is shorter than the grid, so they move on every simulation
frame; September passes 20, 320ms, and moves on every third.

That gives lifetimes equal to the path lengths, which is the check: April's 298
points last 36.7s against 36.9 predicted, May's 180 last 22.1 against 22.3,
June's 817 last 101.1 against 101.3, September's 34 at every third tick last 12.2
against 12.6. Every firefly event in the file carries `arg 0`, so under the
expiry rule they were all being cut off at the twenty-second catch-up window and
June's hundred-second walk was showing a fifth of itself.

This is the one place the port cannot avoid an assumption about frame order, and
it is also the one place the original was frame-rate dependent: on a machine that
could not hold 62ms the fireflies crawled. There is no rate here that is a
property of the data.

## The random point, reproduced

`lw::Lcg` is `rtl_rand` (`seg1:1197`) with `RandomBelowImpl` (`seg5:1B89`),
checked against the documented Borland sequence: from seed 1 it produces
346, 130, 10982, 1090, 11656, 7117, 17595, 6415, 22948, 31126. That is the
documented output of the runtime, and what the transcription gives.

The consumers are the three call sites listed in `random.hpp`, and in the shipped
data they reduce further: no cTDiss arm passes mode 2, twenty of the twenty-two
cTOver-family arms pass mode 1 and one passes 2, so the only mode-3 arm in the
file is March's kind 42. Everything else is a cSStar.

`Scene::DrawRandomPoints` runs at every seek and assigns the values in the order
the engine takes them, which is a property of when each Load runs: the seek walks
the event list re-spawning in list order (`seg15:1D4C`), `PumpEvents` then takes
one event per simulation frame still in list order (`seg15:19EF`), and
`cSStar::Step` re-Loads on each completed revolution of its band (`seg20:0657`)
from the effect update, which `cMonth::vf4` runs after `PumpEvents`. Sorting the
sites by (frame, pump before update, event index) reproduces the sequence.

The seed is reset on each seek, because a seek here models a freshly launched
process. That is exactly what a clip is, and it is what makes scrubbing
repeatable; a real process that seeks twice would carry the sequence over.

What made this worth doing was visible. March's line storm spawns seven cTMOver
sheets between 04:31:10 and 04:31:20 on the 31st, all live until 12:23, and their
point lists hold **four** entries. The stand-in was `event.time % 4` on events
five seconds apart, which round-robins: 2, 3, 0, 1, 2, 3, 0. Every point used, in
order, maximum overlap. `RandomBelow(4)` produces that arrangement once in
sixteen thousand draws, and on screen it read as a regular tiling. The sequence
gives 0, 0, 1, 0, 1, 0, 2.

### The position in the sequence

`cArtFile::LoadRandomPoint` picks through `RandomBelow` (`seg5:1AE0`), which is
`rand() * n / 0x8000`, and `rtl_rand` (`seg1:1197`) is the Borland LCG:

    seed = seed * 0x015A4E35 + 1
    return (seed >> 16) & 0x7FFF

The seed lives at `DS:0x8DD0`, is **1** in the image, and `srand` is never
called. The sequence is therefore fixed and known, which settles the question of
whether the engine's randomness can be reproduced. It can.

The position in that sequence is a separate matter, and an exact one.
`RandomBelow` has **three** call sites across the image:

```
seg20:0417  cSStar::Load, choosing the sprite when the object has no span
seg24:0A64  cArtFile::LoadRandomPoint,     called only from cSStar::Load
seg24:15A4  cArtFile::LoadRandomPointInto, called from cTOver::Load mode 3
```

No other code in the program calls `rand()`. The position in the sequence is
therefore exactly the number of `cSStar::Load` and mode-3 `cTOver::Load` calls
since the process started. Since the seed is 1 in the image and `srand` is never
called, the first draw after launch is the first draw of the sequence.

That makes the generator reproducible in principle and gated on one thing in
practice: the order those Loads happen in. They happen at a seek (every
re-spawned event, in event-list order), from `PumpEvents` (one event per
*simulation* frame), and from `cSStar::Step` on each completed revolution of its
band. `cMonth::vf4` alternates simulation and paint frames on whether anything
damaged the last one, so which frame a pump lands on is a property of the frame
loop. The RNG is therefore not a separate piece of work from the frame loop; it
falls out of it.

## A firework is one revolution of a palette band

`cCycOver::Build` subscribes the effect to the band whose first or last entry
equals its key, and `cCycOver::Step` (`seg7:12AF`) then watches that band's
rotation offset: 0 to 1 when it reaches the trigger, 1 to 2 when it leaves, 2 to
0 when it comes back, at which point the object dies. The clock is never
consulted, and neither is the expiry at `+0x10`.

The highest rate in the file is 3300 against a threshold of 4915, so a band never
advances more than one step in a frame and the offset visits every value in turn.
That reduces the machine to a pair of step counts on the band's timeline: the
first step at or after the spawn that is congruent to the trigger, and that step
plus one whole extent. October's four ghosts a night are 110 frames each, which
is one revolution of the 24-entry band at 199-176 rate 1074, or 6.8 seconds.

This is what put July's fireworks on screen. Half of July's kind 28 events carry
a negative `arg`. Under the expiry rule they are dead on arrival and nothing
draws; under the rule the class implements, the other half each burst for
one revolution of band 133, about two seconds. An earlier note here said all 278
were negative, which a count contradicts: the split is 139 negative to 139 zero,
and the negative ones are the previous day's copies that `PumpEvents` filters
out. See "A negative arg means the event never runs" above.

A burst behaves as more than a static sprite. Object 7100 is a path painted as an index
ramp across the band, so the rotation walks the bright colour along it: a rocket
climbs from the castle, arcs over and opens into a starburst. The same trick
carries October's ghosts, which are 56x108 and 70x106 trails over indices 178 to
212 and spiral up the tower over one revolution of the 24-entry band at 199-176
rate 1074, 6.8 seconds. Both classes hold still; the palette does the moving.

An effect whose key matches no band in the live set never appears at all, because
`FindBandByEndpoint` returns null and Build discards it. That is a scene whose
cycling schedule has moved on, not an error. The question is asked at the moment
the effect spawned: three of July's kind 28 objects at 20:00 on the 4th find
band 133 and two find nothing, because their events name keys 193 and 175 and
neither is live then. If the band is retired later, `cColorCycleInfo`'s
destructor nulls the effect's back-pointer through `OnCycleGone` and the effect
dies on its next Update.

## The sky stencil, and the moon that was drawn twice

Two defects showed up as one symptom: sky effects painted across the frame,
and a large soft disc dragging along behind the moon.

**The disc was the moon's glow, drawn a second time in the wrong place.**
January's kind 38 objects are 125x125 and 157x157 radial gradients with a hole
at the centre, which is the halo the moon wears. Kind 37 and 38 were being added
to the moon list, which walks the month's section 4 arc, **and** falling through
to the generic overlay path, where the fallback placement put a second copy
wherever it happened to resolve. Two moons: one travelling correctly, one halo
parked mid-frame. `Place` returns for kinds 37 and 38, because `moons_` owns them.

**The stencil is the month's bitmap at base id plus two.** Every month's vf7
loads section 0 record `month*1000 + 2` into `cMonth+0x44`, and it is 1bpp and
exactly backdrop-sized. `cStars` (`seg20:0AB2`), `cCloud` (`seg7:090A`), `cMoon`
(`seg16:0AE6`) and `cTMOver` (`seg21:1C9B`) all reach back through
`cGraphic+0x08` and blit it into their scratch before the scratch reaches the
screen.

Measurement settles the sense of it, where reading the blit does not. On
January's 1002:

    bit clear   7,340 px (4.7%)   mean luma 174   sd 19   mean row  36
    bit set   149,290 px (95.3%)  mean luma  69   sd 71   mean row 236

The clear side is bright, smooth and near the top: it is the sky between the
mountains and the trees. The set side is dark, varied and spread down the
frame: it is the scene. So an effect draws where the bit is **clear**, and the
4.7% is genuinely how much sky this scene has.

That figure is why the defect was easy to miss in a still. Unmasked, the star
field covers the frame and reads as a slightly noisy night; masked, it is a
scatter of stars in the gaps, which is the effect the stencil was drawn for.

## Three defects behind one look

**The moon's halo was corner-anchored.** cMoon builds a cPoint from the
interpolated position and hands it to `cRect::CentreOnPoint` -- once in Load
(`seg16:0687`) and again every move (`seg16:094D`). The traversed point is the
sprite's centre. Anchoring by the corner instead put January's 157x157 halo 78px
down and right of the 19x19 disc it belongs to, so the hole in the middle of the
gradient sat nowhere near the moon.

**The render clock was whole seconds.** The .ART authors its times in seconds and
this port rendered on them, so a 60fps clip showed sixty copies of each engine
second: everything snapped at 1Hz. The render path now takes milliseconds.
Frames within one 62ms window are identical and the scene steps between them,
which is the engine's real rate -- about sixteen updates a second, not one.

**cTDiss needs a placement rule, or every full-scene weather sheet drops.**
`cTDiss::Spawn(id, now, minutes, mode)` carries a mode of its own as the fourth
argument, numbered differently from `cTOver::Load`'s: 1 is a section 8 point at
the id the arm passes, 2 is a section 4 list at the event's param, and 3 is the
origin. Mode 3 is how a 345x454 sheet is placed, and it is what snow, rain and
the storms are made of. January's kind 9 is `Spawn(ev+0x0E, now, 5, 3)`: the
event's obj is a 345x454 bitmap that is 13% non-zero, and it is the snow.

A second defect sat behind that one. The helper reading arguments out of
`kinds.hpp` counted *numbers*, not commas, so it read
`Spawn(ev+0x0E, now, 5, 3)` as though its first argument were 5, the ramp length
in minutes. Every sheet then asks for bitmap 5, finds no image, and never draws.
The miscount survives only because the arms it was tested against, `cStars` and
`cSStar`, pass numbers in every position.
