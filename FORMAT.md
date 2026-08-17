# The `.ART` sections, and the code that reads them

Section by section, with the routine that reads each. The class model behind it is
in [PORT.md](PORT.md); what these sections drive is in [SCENE.md](SCENE.md).

## The bitmap codec

Section 0 records are an eight-byte header followed by compressed pixels:

```
+0  u16  zero in every record in LVNGWRLD.ART
+2  u16  (1 << 8) | bits per pixel, so 0x0108 or 0x0101
+4  u16  width
+6  u16  height
```

`seg23:0D47`, called from `seg3:08EC` and `seg3:0A03`, is a PackBits variant
over a **signed** control byte:

```
c >= 0   copy the next c + 1 bytes
c <  0   repeat the next byte 2 - c times, i.e. 258 - (unsigned)c
```

Both branches re-test the destination cursor before every byte, so an
overshooting run truncates, never overflows.

8bpp rows have no padding at all; 1bpp rows pad to whole bytes, `(w + 7) / 8`.
With that, all 484 section 0 bitmaps in `LVNGWRLD.ART` decode to exactly their
pixel count: 461 at 8bpp and 23 at 1bpp. The 1bpp images are masks, all
345x454, one per scene plus eleven more.

## Colour

Section 1 records are all exactly 772 bytes: a four-byte header then 256 RGB
triples. `cColorTable` (size 8) is a `LocalAlloc`'d block of `count` four-byte
entries at binary +4 with the count at +6, defaulted to 256 by `seg24:18BA`;
`seg24:19A4` allocates and `seg24:19E7` frees.

`(255,255,255)` appears as a reserved slot, not a colour: 15,973 of them
across the 742 palettes in `LVNGWRLD.ART`.

The write path is `seg4:0A60`, `SetPaletteRange(start, count, entries)`. It
copies `count * 4` bytes into the master palette the original kept at `DS:0x8FCE`
and then calls either `AnimatePalette` or `SetPaletteEntries` depending on the
flag at `DS:0x8F6A`, which records whether the display driver handed back an
animatable palette; `DS:0x8FBE` is the dirty flag and `DS:0x8FCC` the `HPALETTE`.
Both paths write the same entries. The difference is whether pixels
already on screen change colour without a redraw. That is the mechanism the
whole "living" effect is built on.

`cWinColorTable` and its `cWinAnimColors` / `cWinStatColors` pair are 1032 bytes:
the header, 256 four-byte entries at binary +4, and an enable flag at +0x404.

## Scene dispatch

`cFerrari::vf4` (`seg10:0274`) is `SetMonth`. It calls the `cArt` base, frees any
existing month object at binary +0x1A, reads the month index at `cArt+0x0A`,
bounds it to 0..11 and jumps through a twelve-entry table at `seg10:093F`. Each
case allocates its month and writes the `cObject` -> `cMonth` -> `cXxx` vptr
chain.

Every case checks out against the RTTI sizes, which is a strong signal that the
table is read correctly:

| case | class | `new()` | declared |
|---|---|---|---|
| 0 | cJan | 156 | 156 |
| 1 | cFeb | 144 | 144 |
| 2 | cMar | 144 | 144 |
| 3 | cApr | 132 | 132 |
| 4 | cMay | 148 | 148 |
| 5 | cJun | 124 | 124 |
| 6 | cJul | 140 | 140 |
| 7 | cAug | 124 | 124 |
| 8 | cSep | 150 | 150 |
| 9 | cOct | 148 | 148 |
| 10 | cNov | 136 | 136 |
| 11 | cDec | 160 | 160 |

So the index at `cArt+0x0A` is zero-based. The `inc bx` / `dec bx` pair before
the range check is a peephole artefact and nets to nothing.

## Palette cycling

This is the effect the product is built on, and it is three pieces.

**The declaration.** Section 2 records are `u16 zero, u16 count`, then `count`
six-byte `(low, high, rate)` triples. Record sizes match `4 + count * 6` exactly
across the file.

**The advance.** `seg22:0F75`, called once per band per engine update:

```
if (done) return false
accum += rate
if (accum < 0x1333) return false        // 4915
accum -= 0x1333
phase++
if (phase > abs(low - high)) {          // seg15:21C2 is abs
    phase = 0
    if (oneshot) done = 1
}
return true
```

**The rotation.** `seg24:1B0F`, called from `seg22:1455` as
`RotateBand(table, low, high, phase)`. It takes `first`/`last` as the min and
max of the pair, `size = last - first + 1`, and `delta = size - shift` when
`low < high` or `delta = shift` otherwise. It copies the band into a 1024-byte
stack buffer indexed by absolute palette index, then writes back
`entries[first + i] = tmp[(delta + i) mod size]`. A `shift` of 0 returns
immediately and a `shift` of 1 has a dedicated fast path at `seg24:1A57`.

So an ascending band walks toward higher indices and a descending pair runs the
other way. `tests/check.cpp` pins both directions.

### On the update rate

`seg25:04C7` is `GetTickCount() >> 4`, and the scheduler at `seg22:146D` sets the
next due time to `tick + 1`. That makes 62.5 Hz the **ceiling** the scheduler
asks for, not the rate the engine achieved: `Advance` takes exactly one step per
call regardless of elapsed time, so cycling speed follows the frame rate the
machine actually managed, which on period hardware is far lower, nearer 6 Hz.

This matters for a port. Driving `Advance` from a modern 60 Hz loop runs the
animation roughly ten times too fast. The step count is left as a caller
decision in `tools/artcycle.cpp`, and is not wired to wall-clock
time, because the original had no time-scaling to transcribe.

### Verified end to end

```sh
./build/artcycle LVNGWRLD.ART 6000 40 4 out/cyc
```

Parses ten bands for the crystal cavern scene, and the rendered frames differ
in the waterfall and the crystals:

```
band 192..199 rate 1920   band 112..143 rate 3456   band  88..95  rate 3456
band 208..215 rate 2688   band 104..111 rate 4836   band  80..87  rate 2304
band 144..175 rate 2688   band  96..103 rate 4914   band 216..223 rate 3456
                                                    band 176..185 rate 4914
```

A rate of 4914 is one below the 4915 threshold, so those bands step on almost
every update; 1920 steps roughly every third.

## Sections, and what reads them

`cArtFile::vf3(section, id)` hands a record to a consumer. Ten thin wrappers in
segment 24 each hard-code a section index, so the map is read, not
inferred:

| section | wrapper | consumer | records in LVNGWRLD.ART |
|---|---|---|---|
| 0 | `seg24:124F` | `seg3:0721`, the image code | 484 bitmaps |
| 1 | `seg24:17C9` | `seg24:1C0F`, colour tables | 742 palettes, all 772 bytes |
| 2 | `seg24:170C` | `seg22:17A1`, cycling sets | 112 cycle sets |
| 3 | `seg24:1192` | `seg18:1673`, the palette timeline | 12, one per month |
| 4 | `seg24:1543`, `seg24:164F` | stream reads and `seg22:0810` | 235 point lists |
| 6 | `seg24:13C9` | `seg22:0810` | 12, one per month |
| 7 | `seg24:130C` | `seg22:0A10`, the cycling schedule | 12, one per month |
| 8 | `seg24:1486` | `seg25:0149` | 241, all four bytes |

Sections 3, 6 and 7 having exactly twelve records each is the giveaway that they
are per-month.

`cJan::vf7` at `seg11:0437` is where the three per-month sections land, and the
other eleven months are the same function with a different literal:

```
cMonth::vf7(artfile, id)                    base bitmap, section 0
seg24:1192(artfile, 1000, this->+0x2C)      palette timeline, section 3
seg24:130C(artfile, 1000, this->+0x3C)      cycling schedule, section 7
seg24:13C9(artfile, 1000, this->+0x38)      events, section 6
```

Sections 3 and 7 both hold `(u16 id, u32 time)`-shaped records and both name ids
that resolve in section 1. Reading section 7 as the palette timeline therefore
produces a picture, never an error. It is the wrong id space:
January's schedule names cycling sets 1000 to 1024 while its timeline names
palettes 1000 to 1073.

## The event stream

`seg22:0810` is the shared loader behind sections 4 and 6:

```
count = stream.ReadU16()          -> cWorkList binary +0x08
bytes = count * recordSize        -> a u32 at binary +0x0A, per instance
buf->SetSize(bytes); lock; read; unlock; buf->SetByteOrder(stream's flag)
```

So `cWorkList` is `{ cHandle* buf; u16 count; u32 recordSize; }`, which is
exactly the 14 bytes the RTTI declares. The record size lives in the object, not
the loader, which is why one routine serves several sections.

The sizes fall straight out of the files, since `(size - 2) / count` has to be a
whole number for every record: section 4 is 4 bytes, section 7 is 6, and
**section 6 is 14**.

A 14-byte event is `u32 time, u16 kind, s32 arg, u16 obj, u16 param`, with
`0xFFFF` meaning no object. `time` is seconds since 00:00 on day 1 of the month.
Running `./build/artevents LVNGWRLD.ART` over all twelve streams:

```
month  1: 1169 events, monotonic, span 31.0 days, 10 kinds
month  2:  298 events, monotonic, span 28.8 days,  7 kinds
month  3:  819 events, monotonic, span 31.0 days,  7 kinds
month  4: 1327 events, monotonic, span 30.0 days,  4 kinds
month  5: 3771 events, monotonic, span 31.0 days,  8 kinds
month  6: 2300 events, monotonic, span 30.0 days,  2 kinds
month  7: 3108 events, monotonic, span 30.9 days,  6 kinds
month  8: 8432 events, monotonic, span 31.0 days,  2 kinds
month  9:  413 events, monotonic, span 30.0 days,  8 kinds
month 10:  402 events, monotonic, span 31.0 days,  8 kinds
month 11:  151 events, monotonic, span 29.8 days,  5 kinds
month 12:  391 events, monotonic, span 30.8 days, 10 kinds
```

Every stream is time-ordered, and every span matches its calendar month: 31 days
for January, March, May, August and October, 30 for April, June and September.
February runs 29, so the file is set in a leap year. Times land on five-minute boundaries. That is as strong a
confirmation of both the time base and the record layout as the file can give.

Section 6 ids are `month * 1000`.

## The scene hooks

`cMonth` has eleven slots. All twelve months override 0, 1, 2 and 6 through 10;
only May overrides 3; nobody overrides 4 or 5.

| slot | base | role |
|---|---|---|
| 0 | `seg15:0000` | Init |
| 1 | `seg15:02E1` | Construct, 1735 bytes of sub-object building |
| 2 | `seg15:09A8` | destructor |
| 3 | `seg15:0C17` | clears binary +0x4C then runs two helpers |
| 4 | `seg15:0D38` | inherited by every month |
| 5 | `seg15:0FD9` | `SetTime(long)`: stores the time at binary +0x24 and forwards it |
| 6-10 | `seg15:1026` and on | the per-month scene hooks; the base of slot 6 is an empty stub |

So the twelve scenes differ entirely by virtual override, with no dispatch
switch anywhere. That is the shape the rest of the port has to grow into.

## The scene inventory

`cMonth::vf8` is the scene-construction hook: each month's override builds that
scene's effect objects. Every month lives in a segment of its own, and that is
why the listing splits so cleanly.

Construction sites are found without reading a line of the bodies. Borland walks
the inheritance chain writing each vtable offset into the object at +2, so a
cluster of `mov word ptr es:[bx+2], imm` identifies both the class and the
function building it; the deepest class in a cluster is the one being
constructed. `tools/ctors.py` does this. The one subtlety is that the live-object
counter update sits between the writes, so they are grouped by proximity rather
than required to be contiguous.

Seventy-eight scene objects across the twelve months:

```
       Cloud CycNM Fairy FireFly Firewrk Moon MovImag SStar Stars TDiss TMOver TOver  total
Jan        1     .     .       .       .    2       .     1     1     2      .     3     10
Feb        1     .     .       .       .    .       .     1     1     1      .     3      7
Mar        1     .     .       .       .    .       .     1     1     2      1     1      7
Apr        .     .     1       1       .    .       .     .     .     1      .     1      4
May        1     .     .       1       .    .       .     .     1     2      .     3      8
Jun        .     .     1       1       .    .       .     .     .     .      .     .      2
Jul        1     .     .       .       1    .       .     1     1     1      .     1      6
Aug        .     .     .       .       .    .       2     .     .     .      .     .      2
Sep        1     .     .       1       .    .       .     1     1     2      .     2      8
Oct        1     1     .       .       .    2       .     1     1     1      .     1      8
Nov        1     .     .       .       .    .       .     1     1     1      .     1      5
Dec        1     .     .       .       .    1       .     .     1     3      .     5     11
```

This is a content map derived purely from vtable writes, and it lands where the
the artwork calls for:

- July is the only month with a `cFirewrk`, and July's event stream is the one
  whose almanac entry is the Fourth.
- `cFairy` appears in April and June only; `cFireFly` in April, May, June and
  September. Spring and summer.
- August is the only month with `cMovImag`, and it has two of them. August is
  the underwater scene.
- `cMoon` is January, October and December. `cStars` and `cSStar` skip April,
  June and August entirely, which are the bright scenes.
- June and August are the sparsest at two objects each; December is the richest
  at eleven, five of them `cTOver`.
- October is the only month using `cCycNM`.

None of that was assumed. It falls out of the binary, and it agrees with what
the scenes look like, which is the kind of cross-check worth having before
reading a single effect method.

## Into the effect classes

`cGraphic` (size 20) is the base of almost every effect. Its `Init` at
`seg10:151A` clears only two words at binary +0x0C and +0x0E, leaving the far
pointers at +4 and +8 to the constructor. `cTOver` (size 28) adds four words at
+0x14 to +0x1A, and its `vf4` at `seg22:05D2` is the draw:

```
seg3:12DB(+0x14, +0x16)                 two words in, a long out
seg3:00A8(that, obj(+0x08)->+0x16/+0x18, +0x14/+0x16, +0x18/+0x1A)
```

so the four words are a position and a size, +0x08 points at the image holder,
and `seg3:00A8` takes the resulting eight words. `seg3:00A8` makes no GDI calls
of its own, so it queues instead of blitting; the real `BitBlt` paths are
`seg3:0DA2` (clipped) and `seg3:0EDC` (plain).

`seg3:0721` is `cImage`'s loader, and it closes the loop on the codec: it locks
the record handle, calls the decompressor at `seg23:0D47`, and hands the result
to `GDI.SetBitmapBits`. It also names most of `cImage`'s fields, listed in
`include/lw/image.hpp`.

One difference worth carrying: `seg3:083B` rounds the width up to a multiple of
four for the in-memory bitmap, the usual DIB rule, so a 345-wide scene becomes
348 in GDI's buffer. The compressed stream itself is unpadded at 8bpp, which is
why every bitmap decodes to exactly `width * height`. The port keeps the
unpadded form and exposes the GDI stride separately as `GdiStride()`.

## Reading the event kinds

An event's `obj` is a section 0 id, so joining the timeline to the bitmap
directory gives what a kind *is* without reading the handler. A few pixels is a
particle; a few dozen a sprite; 345x454 a scene-wide sheet.
`./build/artevents LVNGWRLD.ART <month>` prints the join.

July, whose almanac entry is the Fourth:

```
kind  5 x61     no object
kind 11 x45     25x17  25x18  40x24  49x24 ...
kind 19 x243    no object
kind 23 x2415   1x1(75)  1x2(436)  1x3(625)  1x4(99) ...
kind 28 x278    42x153(34)  73x149(56)  95x158(4)  122x155(46) ...
kind 29 x66     345x454(66)
```

Two and a half thousand one-and-two-pixel objects, two hundred and seventy-eight
large bursts, sixty-six full-scene events. Sparks, shells and the flash that
lights the valley end to end. July is also the only month that constructs a
`cFirewrk`.

August, the underwater scene, has only two kinds and the most events of any
month:

```
kind 25 x8040   4x4(395)  5x4(1583)  6x5(1714)  7x5(3562) ...
kind 26 x392    8x4(9)  12x10(7)  16x5(6)  17x11(3) ...
```

Eight thousand four-to-seven pixel objects and three hundred and ninety-two
larger ones. Bubbles and fish. August is also the only month that constructs a
`cMovImag`, and it constructs two.

January reads the same way: kind 23 is 952 events on 2x3 to 5x7 objects, which
is falling snow, and kind 38 is ten events on 125x125 and 157x157 objects.

Kinds whose `obj` is always `0xFFFF` carry no bitmap. They are timeline state,
not something drawn.

This is inference from data, not transcription of code, so it is written down as
a reading and not as a fact about the binary. It is a strong reading: it agrees
independently with the per-scene class inventory, which was derived from vtable
writes with no sight of the event streams.

## The palette path, read from the code

Read at last, and it is not what `src/scene.cpp` implements.

`cMonth::vf5` (`seg15:0FD9`) is `SetTime(long)`. It stores the time at `+0x24`
and, if the keyframe list at `+0x2C` exists, converts it (`seg25:051D`) and
calls `seg15:1E89`, which calls `seg15:1140`. That last routine is 1822 bytes
and answers "what does the scene look like at time t" by itself.

What it does:

1. Walks the keyframe list with `cList::At` looking for the **bracketing pair**:
   the entry at or before `t` and the one after. Not the latest entry, a pair.
2. Caches the current keyframe at `cMonth+0x5C` and returns early if it has not
   changed, so the palette is only rebuilt on a keyframe boundary.
3. If the keyframe's field at `+0x0A` is non-zero, it loads **two** palettes,
   `+0x08` and `+0x0A`, allocates a 256-entry `cColorTable` at `cMonth+0x58`,
   and calls `seg8:1E8E` with the `cFader` at `cMonth+0x1E`, both palettes, the
   table, and the keyframe's `+0x0C`. That is a blend, and `+0x0C` is its mix.
4. Otherwise it loads the single palette at `+0x08` straight into the table
   (`seg24:17C9`).
5. Back in `seg15:1E89`: if `cMonth+0x56` is set, `seg22:13C1` applies the
   cycling list to the table, then `seg4:140A` pushes all 256 entries to the
   display palette and `seg24:1A15` finishes.

So a keyframe is `{u32 time, u16 paletteA, u16 paletteB, u16 mix}` and the
engine **interpolates between two palettes through a `cFader`**. The dawn ramp
is not eighteen discrete steps, it is a continuous blend.

`src/scene.cpp` steps to the nearest key and carries reserved slots forward.
That is a different mechanism that happens to look plausible in a still frame.
It is why mountains go black, why lighting is wrong at hours that have no
keyframe, and no adjustment to the fallback repairs it: the
missing piece is `cFader` and `seg8:1E8E`, neither of which has been read.

### How this was missed

Function starts were seeded only from far-pointer relocations, which finds
everything reachable through a vtable or from another segment. Borland also
emits functions reached only by a near call within one segment, and both
`seg15:1E89` and `seg15:1140` are among them. Adding near-call seeding to
`tools/nedis.py` took the function count from about 500 to **1075**, totalling
169,300 bytes of code. Half the engine was not in the listing at all.

### Scale of what remains

| | |
|---|---|
| functions | 1075 |
| bytes of code | 169,300 |
| largest | `cDec::vf8` 2876, `cJan::vf8` 2665, `seg15:1140` 1822 |
| read in full so far | the container, the codec, the cycling advance and band rotation, the stream and list layer |

`tools/functions.json` lists every one with its segment, offset and size, so
coverage can be counted, not asserted.

## cMoon, read

`cMoon` is 62 bytes on `cGraphic` and adds no virtual slots, so it is driven by
non-virtual calls from its month, never through a vtable. Three methods:

`cMoon::Load` (`seg16:0572`) builds the mask (`seg3:0AD4`), loads a section 0
bitmap (`seg24:124F`) and a section 4 point list (`seg24:164F`), then sets up its
rectangles.

`cMoon::Update` (`seg16:07B7`) is the motion, and it is a straight per-mille
traverse:

```
p = Progress(start = this->+0x0C->+0x04, now, duration = this->+0x10)   seg15:185E
if (p == this->+0x24) return false                  // nothing to do
this->+0x24 = p
x = this->+0x2A * p / 1000 + this->+0x3A
y = this->+0x2C * p / 1000 + this->+0x3C
if (x, y) unchanged from +0x26/+0x28 return false
```

So the moon runs in a straight line from `(+0x3A, +0x3C)` by `(+0x2A, +0x2C)`
over a window that starts at `+0x0C->+0x04` and lasts `+0x10`. That is the
moonrise.

`cMoon::Draw` (`seg16:0A83`) is three calls: a clipped blit of the background
under the old position (`seg3:0DA2`), `seg3:0FFF`, then the masked sprite blit
(`seg3:0111`).

One piece is still missing before it reaches the screen, the instance source:
`cJan::vf8` constructs two of them and supplies the image, start, duration,
origin and delta. That function is 2665 bytes and has not been read.
