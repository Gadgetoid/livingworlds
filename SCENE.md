# Composing a scene

One frame, from the base bitmap to the blit. The sections it reads are described in
[FORMAT.md](FORMAT.md).

`include/lw/scene.hpp` assembles a frame at a given scene time. What each piece
rests on:

| piece | source | status |
|---|---|---|
| base bitmap | section 0, id `month*1000` | transcribed |
| palette timeline | section 7, `(u16 palette, u32 time)` | data, validated |
| palette semantics | reserved slots | transcribed rule |
| colour cycling | section 2 + `seg22:0F75` + `seg24:1B0F` | transcribed |
| overlay bitmap | event `obj`, a section 0 id | transcribed |
| overlay position | section 8 point, or section 4 path | data |
| firing time | `time + ((arg mod 86400)+86400) mod 86400` | data, validated |
| overlay lifetime | **not in the file, not transcribed** | display choice |
| overlay colours | **not in the file, not transcribed** | synthesised |
| per-effect animation | **not transcribed** | absent |

### The palette timeline, transcribed

The timeline is **section 3**, loaded by `seg18:1673` into `cMonth+0x2C`. One
key per entry:

```
count = ReadU16()
repeat count:
    palette = ReadU16()                 -> cColorInfo +0x08
    if (int16)palette < 0:                 a negative id flags a blend
        palette  = -palette
        palette2 = ReadU16()            -> +0x0A
        mix      = ReadU16()            -> +0x0C
    time = ReadU32()                    -> +0x04
```

All twelve records are consumed to the byte by that reader and every id resolves
in section 1; `lw_check <file.art>` asserts both. January has 630 keys of which
60 are blends.

`seg15:1140` then does, for a time `t`:

1. Walk for the **bracketing pair**: `next` is the first key at or before which
   `t` falls, `prev` the key before it. At the ends both collapse onto the one
   key there is.
2. Build each key's palette. One palette id loads straight through `seg24:17C9`;
   two ids load both through `seg24:0CAE` and mix them at the key's fixed `mix`.
3. The two tables slide instead of reloading: passing a key promotes the table
   built for the key ahead to the key behind. That is the cache at `cMonth+0x58`
   through `+0x66`.
4. `seg15:185E` gives the per mille of the way from `prev.time` to `next.time`,
   clamped at both ends, and the fader blends the two tables by it into
   `cMonth+0x04`.

So the dawn ramp is a continuous blend, not eighteen discrete steps, and the
"repeating base day with dated overrides" rule that stood here before was
inferred and is gone.

The rebuild test at `seg15:179D` has two arms: rebuild on any change of mix, or
rebuild only once the mix has moved 25 per mille. Only the first is reachable,
because `cMonth::vf0` at `seg15:0149` sets the flag it tests to 1 and nothing
writes it again.

### The clock

The scene clock is seconds since 00:00 on day 1 of the month.

`cMonth::vf4` at `seg15:0D38` is the per-frame tick:

```
now = seg25:0870(this->clock)          // SceneTimeOfDay + (SceneDayOfMonth-1)*86400
if (cRgn::IsEmpty(this->damage)) {     // seg25:041B, nothing to repaint
    cMonth::StepCycleEvents(now)       // seg15:1F5C, section 7 -> section 2
    cMonth::PumpEvents(now)            // seg15:198F, section 6
    cMonth::ApplyTime(now)             // seg15:1E89 -> seg15:1140, section 3
    this->vf10(now)                    // update every live effect, which damages
} else {
    cMonth::StepCycling()              // seg15:200F, rotate the bands
    cMonth::Render(this, 1)            // seg15:0C91, repaint and clear the region
}
```

The branch is on the damage region, not on elapsed time, so a scene whose effects
move every tick alternates simulation with paint and one that is still runs the
simulation every frame. Either way the band advance happens once, because
`ApplyTime` reaches it on both outcomes; see "The cycling rate is not a setting"
in [FINDINGS.md](FINDINGS.md).

Sections 3, 6 and 7 are all authored on that clock, whose range is a month.

`cMonth::SetTime` (`seg15:0FD9`, vf5) reaches `ApplyTime` too, and it does use a
seconds-of-day value from `seg25:051D`. It is the setter behind the preferences
dialog, not the running path. Taking it for the running path -- which this port
did for one pass -- collapses every day of the month onto day 1: January's noon
palette is 1020 on the 1st and 1046 on the 20th.

### The cycling schedule

Section 7 is the schedule, loaded by `seg22:0A10` into `cMonth+0x3C` as
`(u16 set, u32 time)` pairs. `seg15:1F5C` reads it. The set named by the last
event at or before `t` (`seg22:0AF4`) is loaded from section 2 by `seg24:0858`
and handed to the live cycling list (`seg22:18CC`). The time of the next event
(`seg22:0BA3`) is cached at `cMonth+0x40` so the scan only repeats when it
is reached. "Installed" overstates it: the list migrates towards the new set over
the following frames and keeps every band the two sets have in common.

January's day runs through sixteen sets. They are the same four or five bands --
140-143, 160-175, 192-207 and 208-223, the last two stored descending so they
run the other way -- with the membership and rates changing hour by hour.

### Effect colours are in the file

The claim that effect objects write their own palette bands at runtime does not
survive contact with the code. The global colour object at `DS:0x8F9C` has
exactly two readers outside the setup in segment 2:

| reader | what it does |
|---|---|
| `cColorTable::Commit` `seg24:1A15` | `vtable[+0x0C](entries+1, start 1, count 236)` |
| `seg3:10E9` | `SelectPalette` for a DC |

Segments 7 to 24 contain no other reader; `grep 8f9c disasm/*.asm` lists them all.
The write side is just as narrow. A `cColorTable` is written by the loader
`seg24:1C0F`, the rotation `seg24:1B0F` and `cColorTable::SetEntry` `seg24:1DDA`.
`SetEntry`'s only caller is `cFader::Blend`.

The `(255,0,239)` runs are real, but they are per-palette and they mark the times
an effect *cannot* be running. January's moon band at 160-175 carries that
stand-in in palettes 1011 to 1018, the mid-morning ones. The other sixty-six hold
a ramp of blues and whites. Reading section 7 as the timeline caps the reachable
ids at 1024, pinning the scene near the morning palettes. That, not a missing
runtime fill, is what turns the moon into a magenta silhouette.

The invented ramp is gone and nothing replaced it.

### Not everything with a bitmap is a sprite

January's kind 11 objects are 640x126 and 625x33 against a 345x454 scene. They
are not point-placed sprites; they belong to an effect that composites them some
other way, and drawing one at its point throws a cloud across the frame at
the wrong scale for a single timelapse frame. Assets larger than the scene are
skipped until that effect is read.

### Firing, lifetime and dispatch

All three are read.

`cMonth::PumpEvents` at `seg15:198F` walks the section 6 list in order against
the scene clock, keeping a cursor at `cMonth+0x70`:

```
ev = events[cursor]
if (ev.time > now) { remember ev.time and cursor; stop }
end = ev.time + ev.arg
if (end > now)                                  spawn
else if (now - ev.time < 20 && ev.arg == 0)     spawn
cursor++
```

`cMonth::SeekTo` at `seg15:1C30` is the same walk done once on entry, so a scene
joined mid-timeline picks up everything already running and nothing already over.

### A negative arg means the event never runs

The gate is in `PumpEvents`, before any class sees the event, so it is not
something an effect can opt out of. A negative `arg` puts the expiry before the
start and satisfies neither arm.

Those records are not junk. They are the previous day's copy of a real event.
July's kind 28 splits exactly 139 negative and 139 zero, pairing off: obj
7100 at `t=331200` with `arg -82590` expires at 248610, and the real one at
`t=335010` is 248610 plus a day. The same shape is in every month -- April's
fairies at `t=255000`, June's at `t=0` and `t=97800`, August's 6187 of 8040.
They exist so that a scene joined mid-timeline picks up whatever started
yesterday and is still running, which is exactly what `end > now` computes.

This port bypassed the gate for the cCycOver family, because that family ignores
the expiry once it has spawned and so was never checked against it at all. The
result was 82 phantom fireworks bursting together at 20:00 on the 4th while the
display they belong to is at 21:03. Ignoring the expiry is a rule about how long
an effect lives, not about whether it is born.

`cGraphic::Attach` at `seg10:15C5` is where the lifetime comes from:

```
this->+0x04 = artfile
this->+0x08 = scene
this->+0x0C = event
this->+0x10 = event->time + event->arg          // the expiry, a signed long
```

and each effect's Update compares it: `cTOver::Update` (`seg22:0623`) returns
alive while `expiry >= now`, and on expiry invalidates its rectangle through
`seg15:2073` so the backdrop is repainted. `cJan::vf10` and its eleven siblings
call each live effect's Update once per second and delete whatever returns zero.

Which class an event builds is a switch in the month's `vf8` on
`cArtEvent::Kind`. `tools/kinds.py` extracts all twelve tables; every kind that
occurs in a month's section 6 record has an arm, and every arm but December's
kind 37 is reached by some event. December compiles a `cMoon` arm its data never
uses.

| month | kinds |
|---|---|
| Jan | 5 cStars, 9 cTDiss, 11 cCloud, 19 cSStar, 23 cTOver, 33 cTDiss, 34 cTOver, 36 cTOver, 37 cMoon, 38 cMoon |
| Feb | 5 cStars, 9 cTDiss, 11 cCloud, 19 cSStar, 32 cTOver, 43 cTOver, 44 cTOver |
| Mar | 4 cTDiss, 11 cCloud, 19 cSStar, 21 cTDiss, 31 cStars, 41 cTOver, 42 cTMOver |
| Apr | 1 cFireFly, 2 cTOver, 3 cFairy, 4 cTDiss |
| May | 1 cFireFly, 4 cTDiss, 5 cStars, 11 cCloud, 21 cTDiss, 22 cTOver, 23 cTOver, 24 cTOver |
| Jun | 1 cFireFly, 3 cFairy |
| Jul | 5 cStars, 11 cCloud, 19 cSStar, 23 cTOver, 28 cFirewrk, 29 cTDiss |
| Aug | 25 cMovImag, 26 cMovImag |
| Sep | 1 cFireFly, 4 cTDiss, 5 cStars, 10 cTDiss, 11 cCloud, 19 cSStar, 20 cTOver, 23 cTOver |
| Oct | 4 cTDiss, 11 cCloud, 19 cSStar, 23 cTOver, 31 cStars, 37 cMoon, 38 cMoon, 39 cCycNM |
| Nov | 4 cTDiss, 11 cCloud, 19 cSStar, 30 cTOver, 31 cStars |
| Dec | 4 cTDiss, 5 cStars, 9 cTDiss, 11 cCloud, 22 cTOver, 23 cTOver, 33 cTDiss, 37 cMoon, 40 cTOver, 45 cTOver, 46 cTOver |

### Placement

`cTOver::Load` at `seg22:0294` loads the bitmap, sizes its rectangle from the
image with `cRect::SetExtent`, and then places it by one of three modes chosen
by an argument:

| mode | source |
|---|---|
| 1 | section 8 point at the bitmap's id |
| 2 | section 8 point at `event.param` |
| 3 | section 4 point list at `event.param` |

`cCycOver::Spawn` at `seg21:0F88` is the same idea for the cycling-overlay
family, with the ramp times at `+0x20` and `+0x24` and a phase code from
`cCycOver::PhaseAt` (`seg21:1145`): 1 before the window, 3 inside it, 2 after.

Which mode each arm passes is a per-arm literal in the month's `vf8`, and
`tools/kinds.py` extracts it for all twenty-two arms that call a
`cTOver`-family Load. Twenty pass mode 1; April's kind 2 passes 2 and March's
kind 42, the file's only `cTMOver`, passes 3. Several arms set their arguments
up and then jump into another arm's call instead of emitting one. The extractor
follows that jump.

### The event record, closed

`cWorkList::At` (`seg22:08D5`) seeks to `index * recordSize` and calls the
subclass's slot 3. For the event list that is `cArtEvent::LoadFromStream`
(`seg23:0924`), which settles the field map with no inference left in it:

```
+0x04 = ReadU32()      time
+0x08 = ReadU16()      kind
+0x0A = ReadU32()      arg
+0x0E = ReadU16()      obj
+0x10 = ReadU16()      param
```

Fourteen bytes copied to object offset 4, where `cArtEvent::Time` (+4),
`cArtEvent::Kind` (+8), `cGraphic::Attach` (+0x0A) and `cTOver::Load` (+0x10)
each read.

### Events that never run

An event whose `arg` is negative has an expiry before its start, so the first
Update after it spawns kills it. That is 248 of January's 1169 events, 1646 of
June's 2300 and 6187 of August's 8432.

August was the reason to doubt the rule, because `cMovImag` is the only class it
uses and `cMovImag` had not been read. It has now. `cMovImag::Tick`
(`seg16:160A`) is the same shape as `cTOver::Update` and `cMoon::Tick`:

```
if (this->+0x44) { this->vf3(now); return 1 }      // first tick: Load
if (this->expiry(+0x10) < now) {
    seg15:2073(scene, this->rect)                  // invalidate and die
    return 0
}
this->vf4(now)                                     // move along the path
return 1
```

`cMovImag::Move` (`seg16:1315`) times the traverse on `EngineTick`, not on the
scene clock -- `Progress(this->+0x32, EngineTick() - this->+0x3A, this->+0x36)`
-- so how fast a fish swims is frame-rate bound, but how long it lives is not.
The expiry rule is confirmed across all three classes whose Update has been read.

So the events are inert in the engine as shipped. That is a property of the
authored data, not of this port.

### cTDiss dissolves, and never gets to

`cTDiss::Update` (`seg21:17DA`) is a three-phase effect. `cCycOver::PhaseAt`
(`seg21:1145`) returns 1 before the window at `+0x20`, 3 inside it, and 2 after
the window at `+0x24`; a change of phase re-invokes the object's Load, and
`cTDiss::Step` (`seg21:16BA`) ramps a 0..255 level with `Progress` and drives a
`cDissolve` at `+0x1A` through Begin, Retarget and Step (`seg22:1FA3`, `1FAF`,
`1FBB`). It is a complete stipple fade in and out.

None of it runs. `cCycOver::Spawn` (`seg21:0F88`) computes the ramp bounds from
the `minutes` argument its caller passes:

```
t0 = event.time + minutes*60
t1 = expiry     - minutes*60
```

and then, unconditionally and four instructions later, overwrites both:

```
t0 = event.time
t1 = expiry
```

The raw bytes are `C4 5E 06 26 89 57 22 26 89 47 20` twice over, to the same
`ES:BX`, so it is a dead store pair and not two different objects. The third
guard after it -- rebuild the bounds from `arg/3` if the ramps overlap -- tests
`(t0 - event.time) + (expiry - t1) > arg`, which after the overwrite is `0 > arg`
and false for every event that runs at all.

So `PhaseAt` returns 3 for an effect's whole life, `cTDiss::Step` returns at its
first line, and a `cTDiss` is a plain masked sprite from spawn to expiry.
January passes 5 for `minutes`, so the intent was a five-minute fade at each
end. Drawing these sprites opaque is correct, not a shortfall.

### cCloud crosses the scene

`cCloud::Load` (`seg7:04C4`) does not look the event's param up in any section.
It calls `cPoint::Set(pt, 0, event->param)` and centres the sprite's rectangle
on that, so **the param is the cloud's y**. It then shifts the rectangle left by
the cloud's width and stores the sweep:

```
+0x26 = Left(rect)                       // start x, one width off the left
+0x28 = Width(rect) + Width(scene)       // edge to edge
+0x24 = -1                               // last progress, so the first Move fires
```

`cCloud::Move` (`seg7:0711`) walks it once per second:

```
p = Progress(event.time, now, expiry)
x = +0x26 + (+0x28 * p) / 1000
if (x != Left(rect)) { Offset(rect, x - Left(rect), 0); redraw }
```

These are the 640x126 assets against a 345x454 scene that the old "wider than
the scene" rule dropped. They are not point-placed sprites at the wrong scale;
they are cloud banks that cross the sky over their whole lifetime. Restoring
them takes November from 4 placed overlays to 82 and February from 47 to 119.

### cStars turns the sky with the calendar

`cStars` is a `cTDiss` subclass that overrides slots 3, 4 and 5 into segment 20.
`cStars::Load` (`seg20:0776`) opens by asking the clock what day and what month
it is:

```
dx = SceneDayOfMonth(clock) * 0x127 / 0x1F     // day   * 295 / 31
dy = SceneMonth(clock)      * 0x1A  / 0x0C     // month *  26 / 12
cRect::Offset(sourceRect, dx, dy)              // seg18:1BF8: dx to left/right,
                                               //             dy to top/bottom
```

so the source rectangle into the star bitmap slides 295 pixels sideways across a
month and 26 pixels down across a year. The scene shows a window onto a larger
star field, drifting night to night and season to season. Outside the preferences
dialog and `cStaticArt`, that is the only use of `SceneDayOfMonth`, and it is why
`cStars` needs a calendar at all.

The rest of `cStars::Load` -- 1474 bytes of compositing through `seg3:0686`,
`BlitClipped`, `BlitBackdrop` and `DrawMasked` -- has not been read, so the port
does not draw the offset field yet. The two constants are recorded here because
they are read; drawing on top of a half-read blit is what this project has a
rule against.

### The drawing layer needs no transcription

`BlitBackdrop` (`seg3:0FFF`) has sat at the top of the to-do list since the
first handover as "the unread middle of every effect's draw". It is not a
blocker and it is not an algorithm. The whole of segment 3's drawing layer is
Win16 GDI plumbing:

| routine | what it is |
|---|---|
| `BlitBackdrop` `seg3:0FFF` | `CreateCompatibleDC`, `SelectObject`, `BitBlt` |
| `BlitMasked` `seg3:0111` | the same, plus `SetTextColor`/`SetBkColor` |
| `BlitClipped` `seg3:0DA2` | the same, plus `SelectClipRgn` |
| `BuildMask` `seg3:0AD4` | `SetBkColor` then `BitBlt` to a monochrome bitmap |
| `MakeDIBitmap` `seg3:046B` | `GlobalAlloc` a DIB, `GDI.CreateBitmap` |

The original drew incrementally onto a device context and had to repaint what a
sprite had covered, which `BlitBackdrop` exists for. This port composites into an
eight-bit indexed surface of its own and rebuilds every frame from scratch, which
is equivalent and needs none of it. What does matter from that layer is
geometry -- which source rectangle goes to which destination -- and that lives
in each effect class, not in the blitters.

One rule does come out of it. `BuildMask` calls
`SetBkColor(dc, 0x01000000)`, and in Win16 `0x01000000 | n` is
`PALETTEINDEX(n)`, so the transparent colour is **palette index 0**. The port
had been assuming that; now it is read.

### What the cycling bands are for

July's base bitmap uses 127 distinct palette indices and only three of them fall
in 126..223, which is where every one of July's sixteen cycling bands lives.
Rendering the base scene alone with cycling on and off is byte-identical; with
the overlays drawn at 21:00 it differs by 333 bytes. The bands animate the
effect sprites, not the backdrop, which is worth knowing before concluding from
a palette-only render that cycling is not working.
