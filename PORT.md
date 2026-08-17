# LVNGWRLD.SCR: disassembly and C++ port

`LVNGWRLD.SCR` is the Living Worlds screensaver from *Seize the Day*: a 16-bit
Windows 3.x NE executable, 268,288 bytes, built with Borland C++ 4.5 against
`BC450RTL.DLL` and Borland's `BWCC` custom controls. It carries the art engine
that reads `.ART` plug-in files.

Everything here was derived from the binary. Nothing is carried over from any
other analysis.

## Image layout

| | |
|---|---|
| Module name | `Living_World_Screen_Saver` |
| Description | `SCRNSAVE :Living Worlds Screen Saver` |
| Segments | 25 code, 1 data (segment 26, `DGROUP`, 0x98EA bytes) |
| Imports | BWCC, COMMDLG, GDI, KERNEL, MMSYSTEM, SHELL, USER, WIN87EM, BC450RTL |
| Entry points | 9, all exported window and dialog procedures |

Exported procedures, demangled from Borland's scheme:

```
AboutArtDlgProc    AboutImgDlgProc    AboutHelpDlgProc
ArtMain_WndProc    Ebony_WndProc      Prefs_MH
TimeDlgProc        Tab_Control_Enum   ArtSelDlgProc
```

Segment roles, established from which Win16 APIs each one imports:

| Segments | Role |
|---|---|
| 1 | Borland startup, `InitTask`, `Catch`/`Throw`, `operator new` / `delete` |
| 2 | `WinMain`, window classes, INI persistence, menus |
| 3 | Gallery and preview rendering: `CreateCompatibleDC`, `BitBlt`, `SetBitmapBits` |
| 4 | Display engine: `StretchDIBits`, `CreatePalette`, `AnimatePalette`, region clipping |
| 5 | Dialogs: `GetDlgItem`, `SetWindowText`, scrollbars, `LoadString` |
| 6 | Memory and file layer: `GlobalAlloc`, `_lopen`, `_hread`, `_llseek`, `hmemcpy` |
| 7-24 | The art engine class library. Almost no direct Win16 use. |
| 23 | Animation clock, `MMSYSTEM.timeGetTime` |
| 25 | Region helpers and `GetTickCount` |
| 26 | `DGROUP`: strings, vtables, the message table |

Settings are read from `Lvngwrld.ini`, sections `[Artside]` and `[Gallery]`,
keys `ArtFile`, `xPos`, `yPos`, `xSize`, `ySize`, `StatIndDiff`, `Cycling`,
`Brightness`, `Use16Colors`, `FadeInterval`, `ScreenDelay`, `MonthCycle`,
`DemoMode`.

## Recovering the class model

The build carries Borland RTTI, so the class model is read rather than guessed.

A `__tpdsc__` record is laid out:

```
+0x00  u16   sizeof the object
+0x02  u16   kind, always 3 here
+0x04  u16   offset of the class name, relative to the record
+0x0A  u16   offset of the base-class slot; a relocation there points at the
             base class's own descriptor
+0x1A  u16   inheritance depth including this class
+0x1E  far*  destructor
+0x24  u16   total record length; records are emitted contiguously
```

The name offset at +0x04 is the signature used to find them, because it is the
only field whose value is fixed by the record's own position. All 59 descriptors
parse consistently.

Vtables sit in `DGROUP`:

```
+0x00  far*  the class's __tpdsc__ record
+0x04  4 bytes of Borland bookkeeping
+0x08  virtual slot 0, then one far pointer per slot
```

The object's stored vptr points at slot 0, so it reads as `vtable + 8`. Slot 2
is the destructor, which the descriptor also names, so descriptor-to-vtable
matching is exact rather than heuristic. That yields 59 classes and 283 named
virtual methods.

Objects are `cObject`-rooted: two bytes of padding then the near vtable offset
at +2. Every field offset in the disassembly is therefore four higher than the
corresponding offset in this port.

## What is transcribed

Read from the disassembly and implemented in `src/`:

**`cObject`** (`seg17:0E1A`, `0E26`, `0E32`). Slots 0 and 1 are no-ops in the
base and act as `Init` and `Construct` hooks. The destructor decrements a global
32-bit live-object counter at `DS:0x10`, kept here as `cObject::LiveCount`.

**`cPoint`** (size 8), **`cRect`** (size 12), **`cRgn`** (size 6). `cRect`'s four
words are a Win16 `RECT` verbatim: `seg18:1CEF` copies eight bytes straight out
of the object into a stack `RECT` before calling `IntersectRect`, which fixes
the field order as left/top/right/bottom. `cRect::Init` at `seg18:1B8C` defaults
to `(0,0,1,1)`.

**`cStream`** (size 14) and its two backings. Slot roles were read off the two
implementations:

| slot | cStream | cHandle | cFile | role |
|---|---|---|---|---|
| 0 | `seg21:0000` | `seg6:0000` | `seg6:048C` | Init |
| 2 | `seg2:21E1` | `seg6:0049` | `seg2:2231` | destructor |
| 3 | `seg21:0041` | `seg6:016E` | `seg6:04C7` | Read |
| 5 | `seg21:011A` | inherited | `seg6:0548` | Write |
| 7 | `seg21:01B1` | inherited | `seg6:05F8` | Seek |
| 8 | `seg21:0267` | inherited | `seg6:0654` | SeekToBegin |
| 9 | `seg21:0290` | inherited | `seg6:06B7` | SeekToEnd |
| 11 | `seg21:02E7` | `seg6:00B8` | `seg6:071A` | SetSize |

`cFile` keeps the `HFILE` at binary +0x0E, the open mode at +0x10 and the
filename pointer at +0x12. `Open` is `seg6:03AE`, `Create` `seg6:0405`, `Close`
`seg6:045C`.

One quirk is reproduced deliberately. `cHandle::SetSize` at `seg6:00B8` passes
the full 32-bit request to `GlobalAlloc` but pushes a hard zero for the high
word on the `GlobalReAlloc` path, so growing an already-allocated block past
64K silently resizes it to `bytes & 0xFFFF`. `tests/check.cpp` pins this.

**`cList`** (size 12) and **`cWorkList`** (size 14). `cList` allocates its
backing store in slot 1 rather than in the constructor, because the 16-bit build
could not throw out of a constructor. In the original the store is a `cHandle`
indexed as an array of far pointers with a stride of four (`seg6:0274` and
`seg6:02C1`). That does not survive 64-bit pointers, so the port keeps a vector
and `cHandle` retains only its byte-stream role.

**Stream byte order.** `seg21:009F` reads a raw word through slot 4 and swaps
the halves unless the flag at binary +0x0C is 1; `seg21:0A71` sets that flag.
`cArtFile::Open` sets it from a byte in the file header, which is how one `.ART`
reads on both the Windows and Mac builds of Seize the Day.

**`cArtFile`** (size 76). `Init` at `seg24:0000` shows the shape directly: a
loop of ten iterations zeroing a far pointer at binary +4 stepping by four and a
word at +0x2C stepping by two. So the container is **ten typed sections**, each
a blob plus a record count.

`Open` at `seg24:0258`, transcribed in full:

```
"Day!"                            else message box, throw 16
u8  major, must be 4              else message box, throw 16
u8  byte order   -> SetByteOrder  1 means little-endian
u8  subtype      -> +0x40
SeekRelative(+8)                  eight reserved bytes
u16 scenes       -> +0x4A
for i in 0..9:
    u16 count[i]
    bytes = count[i] * 10         record size is seg21:0AF7, a constant 10
    if bytes: section[i].SetSize(bytes); read; SetByteOrder(stream's flag)
```

A record is `u16 id, u32 offset, u32 size`. Because the header is 15 bytes and
records are 10, the whole directory sits at odd file offsets: the format is
packed, with no alignment anywhere.

This is checked rather than asserted. `tools/artinfo.cpp` drives the ported
reader over the real files, and every record in all nine `.ART` files on this
machine lands inside its file:

```
LVNGWRLD.ART  subtype 1, 12 scenes, sections 484/742/112/12/235/1/12/12/241/28
SAMPLER.ART   subtype 0,  2 scenes, sections 2/2/0/0/0/0/0/0/0/6
DALI, KEEPERS, NATURE, VALLEJO   subtype 0, 12 scenes, 12/12/.../26
PARRISH  14 scenes,  WRITER  30 scenes,  GALLERY.ART  4 scenes
```

Subtype 0 plug-ins use only sections 0, 1 and 9; the Living Worlds file is
subtype 1 and uses all ten. Every section 1 record is exactly 772 bytes, which
is a four-byte header plus 256 RGB triples.

## All 59 classes

Every class the binary declares now exists in the port, at the fidelity the
binary supports and no further.

Two generated headers carry the parts that can be derived mechanically, so they
cannot drift:

**`include/lw/layout.hpp`** is one packed struct per class, byte for byte as the
16-bit build laid it out, each `static_assert`ed against the size in its
`__tpdsc__` record. All 59 assertions pass. Fields recovered from a class's
`Init` are named; everything else is explicit padding rather than a silent gap.

**`include/lw/engine.hpp`** declares all 59 as C++ classes deriving from the
right base, with the recovered fields, the sub-objects each owns typed
correctly, the binary size, and the address of every virtual slot it declares.
Twenty-three are hand-written elsewhere because their methods were read; the
other thirty-six are generated and deliberately have **no methods**, so a class
whose behaviour has not been transcribed says so by having nothing to call.

Field recovery is mechanical. Borland compiles `Init` as a chain of immediate
stores through `es:bx`, one per member, after delegating to the base, so
`tools/fields.py` decodes offset, width and default for every field a class
defaults. `Construct` allocates the owned sub-objects, and the far pointer is
stored right after the allocation, which pairs each `new` with the field it
lands in and therefore types the pointer.

That names 735 of the 2051 bytes of class-declared storage. The rest are fields
a constructor sets from an argument rather than defaulting, so `Init` never
touches them; they are padding in the generated headers instead of guesses.

`cMonth` is the clearest result. A scene turns out to be:

```
+04 cColorTable   +1A cImage          +3C cCycleEventList
+08 cColorCycleList  +2C cColorList   +44 cImage
+12 cRect         +34 cEventWorkList  +48 cImage
+16 cImage        +38 cEventWorkList  +52 cRgn
+1E cFader
```

a palette, a cycling list, four images, a fader, two event work lists, a cycle
event list and a dirty region. 102 of its 112 own bytes are named.

`tests/check.cpp` fails if the class count is not 59, if any recovered class has
no C++ type, or if the two generated headers disagree.

## Coverage

| Layer | Classes | State |
|---|---|---|
| Object root | `cObject` | bodies read |
| Geometry | `cPoint`, `cRect`, `cRgn` | bodies read |
| Streams | `cStream`, `cHandle`, `cFile` | slots 0, 2, 3, 5, 7, 8, 9, 11 read; 4, 6, 10, 12 identified by role only |
| Containers | `cList`, `cWorkList` and their four subclasses | bodies read |
| Container | `cArtFile` | `Init` and `Open` read in full, validated against nine real files |
| Codec | `cImage`, `RleDecode` | `Init`, `Construct` and the decompressor read; all 484 bitmaps decode exactly |
| Colour | `cColorTable`, `cWinColorTable`, `cWinAnimColors`, `cWinStatColors`, `cColorInfo` | layout and the palette write path read |
| Cycling | `cColorCycleInfo`, `cColorCycleList`, `cCycleEvent` | advance and band rotation read and reproduced |
| Art | `cArt`, `cFerrari`, `cStaticArt` | layout read; `cFerrari::vf4` scene dispatch read |
| Scenes | `cMonth` + 12 months | dispatch verified; `vf5` read, slots 6-10 not read |
| Events | `cWorkList` loader, section 6 | loader and record layout read, validated across all twelve months |
| Effects | 15 classes | construction sites and per-scene inventory mapped; bodies not read |

So: 30 of 59 classes have transcribed layout or bodies, and every effect class
is located and counted per scene even where its methods are unread. The path from file to
animated pixels is complete, and the timeline that drives the scenes is parsed
and validated. What remains is what the events *do*: `cMonth` slots 6 to 10 and
the fifteen effect classes, where the weather, fireflies, fireworks, sprites and
one-shot overlays live.

The end-to-end proof is `tools/artshot.cpp`, which drives the ported
`cArtFile` -> `RleDecode` -> `cColorTable` chain and writes a PNG:

```sh
./build/artshot LVNGWRLD.ART 6000 6000 out/jun.png   # 345x454 at 8bpp
./build/artshot LVNGWRLD.ART 1000 1000 out/jan.png
```

Both produce the original artwork.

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
overshooting run truncates rather than overflowing.

8bpp rows have no padding at all; 1bpp rows pad to whole bytes, `(w + 7) / 8`.
With that, all 484 section 0 bitmaps in `LVNGWRLD.ART` decode to exactly their
pixel count: 461 at 8bpp and 23 at 1bpp. The 1bpp images are masks, all
345x454, one per scene plus eleven more.

## Colour

Section 1 records are all exactly 772 bytes: a four-byte header then 256 RGB
triples. `cColorTable` (size 8) is a `LocalAlloc`'d block of `count` four-byte
entries at binary +4 with the count at +6, defaulted to 256 by `seg24:18BA`;
`seg24:19A4` allocates and `seg24:19E7` frees.

`(255,255,255)` appears as a reserved slot rather than a colour: 15,973 of them
across the 742 palettes in `LVNGWRLD.ART`.

The write path is `seg4:0A60`, `SetPaletteRange(start, count, entries)`. It
copies `count * 4` bytes into the master palette the original kept at `DS:0x8FCE`
and then calls either `AnimatePalette` or `SetPaletteEntries` depending on the
flag at `DS:0x8F6A`, which records whether the display driver handed back an
animatable palette; `DS:0x8FBE` is the dirty flag and `DS:0x8FCC` the `HPALETTE`.
Both paths write the same entries, so the choice only decides whether pixels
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

This is the effect the whole product is built on, and it is three pieces.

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
animation roughly ten times too fast. The step count is deliberately left as a
caller decision in `tools/artcycle.cpp` rather than being wired to wall-clock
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
segment 24 each hard-code a section index, so the map is read rather than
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
that resolve in section 1, which is why reading section 7 as the palette
timeline produced a picture rather than an error. It is the wrong id space:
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

Every stream is time-ordered and every span matches its calendar month: 31 days
for January, March, May, August and October, 30 for April, June and September,
and February short. Times land on five-minute boundaries. That is as strong a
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
scene's effect objects. Every month lives in its own segment, which is why the
listing splits so cleanly.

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
artwork says it should:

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
of its own, so it queues rather than blits; the real `BitBlt` paths are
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
directory says what a kind *is* without reading the handler. A few pixels is a
particle; a few dozen a sprite; 345x454 is the whole scene.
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
large bursts, and sixty-six full-scene events. Sparks, shells and the flash that
lights the whole valley. July is also the only month that constructs a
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

Kinds whose `obj` is always `0xFFFF` carry no bitmap and are timeline state
rather than something drawn.

This is inference from data rather than transcription of code, so it is written
down as a reading and not as a fact about the binary. It is a strong reading:
it agrees independently with the per-scene class inventory, which was derived
from vtable writes and knows nothing about the event streams.

## The palette path, read from the code

Read at last, and it is not what `src/scene.cpp` implements.

`cMonth::vf5` (`seg15:0FD9`) is `SetTime(long)`. It stores the time at `+0x24`
and, if the keyframe list at `+0x2C` exists, converts it (`seg25:051D`) and
calls `seg15:1E89`, which calls `seg15:1140`. That last routine is 1822 bytes
and is the whole answer to "what does the scene look like at time t".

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
keyframe of their own, and it is not fixable by adjusting the fallback: the
missing piece is `cFader` and `seg8:1E8E`, neither of which has been read.

### How this was missed

Function starts were seeded only from far-pointer relocations, which finds
everything reachable through a vtable or from another segment. Borland also
emits functions reached only by a near call inside their own segment, and both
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
coverage can be counted rather than asserted.

## cMoon, read

`cMoon` is 62 bytes on `cGraphic` and adds no virtual slots, so it is driven by
non-virtual calls from its month rather than through a vtable. Three methods:

`cMoon::Load` (`seg16:0572`) builds the mask (`seg3:0AD4`), loads a section 0
bitmap (`seg24:124F`) and a section 4 point list (`seg24:164F`), and sets up its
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

What is still missing to put it on screen is where the instances come from:
`cJan::vf8` constructs two of them and supplies the image, start, duration,
origin and delta. That function is 2665 bytes and has not been read.

## Composing a scene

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
2. Build each key's own palette. One palette id loads straight through
   `seg24:17C9`; two ids load both through `seg24:0CAE` and mix them at the
   key's own fixed `mix`.
3. The two tables slide rather than reload: passing a key promotes the table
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
`ApplyTime` reaches it on both of its own outcomes; see "The cycling rate is not
a setting" below.

Sections 3, 6 and 7 are all authored on that clock, and its range is a month.

`cMonth::SetTime` (`seg15:0FD9`, vf5) reaches `ApplyTime` too, and it does use a
seconds-of-day value from `seg25:051D`. It is the setter behind the preferences
dialog, not the running path. Taking it for the running path -- which this port
did for one pass -- collapses every day of the month onto day 1: January's noon
palette is 1020 on the 1st and 1046 on the 20th.

### The cycling schedule

Section 7 is the schedule, loaded by `seg22:0A10` into `cMonth+0x3C` as
`(u16 set, u32 time)` pairs. `seg15:1F5C` reads it: the set named by the last
event at or before `t` (`seg22:0AF4`) is loaded from section 2 by `seg24:0858`
and handed to the live cycling list (`seg22:18CC`), and the time of the next
event (`seg22:0BA3`) is cached at `cMonth+0x40` so the scan only repeats when it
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

Segments 7 to 24 contain no other reader; `grep 8f9c disasm/*.asm` is the whole
list. Nor is there another way in: the only writers of a `cColorTable` anywhere
are the loader `seg24:1C0F`, the rotation `seg24:1B0F` and `cColorTable::SetEntry`
`seg24:1DDA`, and `SetEntry`'s only caller is `cFader::Blend`.

The placeholder `(255,0,239)` runs are real, but they are per-palette and they
mark the times an effect *cannot* be running. January's moon band at 160-175 is
that placeholder in palettes 1011 to 1018, the mid-morning ones, and a ramp of
blues and whites in the other sixty-six. Reading section 7 as the timeline
capped the reachable ids at 1024 and pinned the scene near the morning palettes;
that, and not a missing runtime fill, is what made the moon a magenta
silhouette.

The invented ramp is gone and nothing replaced it.

### Not everything with a bitmap is a sprite

January's kind 11 objects are 640x126 and 625x33 against a 345x454 scene. They
are not point-placed sprites; they belong to an effect that composites them some
other way, and drawing one at its point throws a cloud across the whole frame at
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
July's kind 28 splits exactly 139 negative and 139 zero, and they pair off: obj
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
alive while `expiry >= now`, and on expiry invalidates its own rectangle through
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
| 1 | section 8 point at the bitmap's own id |
| 2 | section 8 point at `event.param` |
| 3 | section 4 point list at `event.param` |

`cCycOver::Spawn` at `seg21:0F88` is the same idea for the cycling-overlay
family, with the ramp times at `+0x20` and `+0x24` and a phase code from
`cCycOver::PhaseAt` (`seg21:1145`): 1 before the window, 3 inside it, 2 after.

Which mode each arm passes is a per-arm literal in the month's `vf8`, and
`tools/kinds.py` extracts it for all twenty-two arms that call a
`cTOver`-family Load. Twenty pass mode 1; April's kind 2 passes 2 and March's
kind 42, the file's only `cTMOver`, passes 3. Several arms set their arguments
up and then jump into another arm's call rather than emitting their own, which
the extractor follows.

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

Fourteen bytes copied to object offset 4, which is what `cArtEvent::Time`
(+4), `cArtEvent::Kind` (+8), `cGraphic::Attach` (+0x0A) and `cTOver::Load`
(+0x10) each read.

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
its own width and stores the sweep:

```
+0x26 = Left(rect)                       // start x, one width off the left
+0x28 = Width(rect) + Width(scene)       // the whole crossing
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
star field, and the field drifts night to night and season to season. That is
the only place outside the preferences dialog and `cStaticArt` where
`SceneDayOfMonth` is used, and it is why `cStars` needs a calendar at all.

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
sprite had covered, which is what `BlitBackdrop` is for. This port composites
into its own eight-bit indexed surface and rebuilds the whole frame each render,
which is equivalent and needs none of it. What does matter from that layer is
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

## What is declared but not transcribed

The remaining 44 classes are present in `include/lw/classmap.hpp` and
`docs/classes.md` with their exact sizes, base classes and slot tables, but
their method bodies have not been read:

- Colour and cycling: `cColorInfo`, `cColorList`, `cColorTable`,
  `cWinColorTable`, `cWinAnimColors`, `cWinStatColors`, `cColorCycleInfo`,
  `cColorCycleList`, `cCycleEvent`, `cCycleEventList`, `cCycNM`, `cCycOver`
- Art: `cArtFile`, `cArt`, `cFerrari`, `cStaticArt`, `cImage`
- Scenes: `cMonth` and `cJan` through `cDec`, eleven slots each
- Effects: `cGraphic`, `cSprite`, `cMovImag`, `cTOver`, `cTDiss`, `cTMOver`,
  `cFairy`, `cFireFly`, `cCloud`, `cMoon`, `cStars`, `cSStar`, `cFirewrk`,
  `cDissolve`, `cFader`
- Support: `cTime`, `cWindow`, `cEventTime`, `cEventWorkList`, `cPointList`

`cFerrari` is the animated art class and `cStaticArt` its non-cycling sibling;
both derive from `cArt`. The twelve month classes each override the same eleven
slots, so the per-scene behaviour is entirely in virtual methods rather than in
a switch.

Some structure is already visible without the bodies being read. `cImage` is 21
bytes, and its `Init` at `seg3:02D6` clears seven fields at binary +8, +0x0A
(a byte), +0x0B, +0x0D, +0x0F, +0x11 and +0x13, leaving the far pointer at +4
alone; the word fields are unaligned, so the original is packed.

## Unresolved

**The error-code table.** Errors are raised by `seg5:1ABF`, which pushes a code
and calls the Borland throw helper at `seg5:1A29`. Throw sites use 2 (open
failed), 3 (create failed), 5 (seek), 7 (read) and 8 (short read). A table of
`{far char*, u16}` records at `DS:0x7EDA` pairs ten message strings with the
codes 1, 5, 6, 8, 11, 14, 10, 2 and 4. Neither field order lines the two sets up
(reading the code after the pointer makes seek 6, reading it before makes read
6), so `include/lw/error.hpp` transcribes the messages in table order and keeps
the throw-site codes, without asserting a mapping.

## Layout

```
LVNGWRLD.SCR          the subject, copied in so the tools are self-contained
tools/                standalone analysis toolchain
  ne.py               NE loader: segments, relocations, entries, exports
  rtti.py             Borland __tpdsc__ recovery
  classmap.py         descriptors to vtables; writes classes.json, symbols.json
  nedis.py            annotated disassembler
  funcs.py            per-function summary of external and internal calls
  genskel.py          writes include/lw/classmap.hpp
  genref.py           writes docs/classes.md
  ctors.py            finds every object construction site by vtable write
  fields.py           recovers field layout from each class's Init
  genlayout.py        writes include/lw/layout.hpp, 59 size-asserted structs
  genengine.py        writes include/lw/engine.hpp, all 59 as C++ classes
  artcheck.py         validates the Open transcription against real .ART files
  artinfo.cpp         same, driven through the ported C++ reader
  artshot.cpp         renders a bitmap with a palette to PNG, end to end
  artcycle.cpp        runs the cycling model over a scene and writes frames
  artevents.cpp       parses and summarises the per-month event streams
  *.spec              Wine Win16 ordinal tables, for naming imports
disasm/               annotated listing, all 26 segments, 82,460 lines
docs/classes.md       every class, its layout facts and its slot table
include/lw/           the port
src/                  the port
tests/check.cpp       behavioural checks plus a dump of the recovered table
```

## Building and using

```sh
cmake -S . -B build && cmake --build build && ./build/lw_check
./build/artinfo /path/to/LVNGWRLD.ART

cd tools
../.venv/bin/python classmap.py            # rebuild the class model
../.venv/bin/python nedis.py -a            # regenerate every listing
../.venv/bin/python nedis.py 6:04C7 0x80   # one function
../.venv/bin/python nedis.py -x 17:0E32    # who calls cObject::~cObject
../.venv/bin/python funcs.py 6             # what each function in seg 6 calls
../.venv/bin/python nedis.py -s "art plug-in"
```

`tools/names.json` is a persistent symbol database. Adding an entry there names
that address in every listing on the next run, which is how the unread classes
should be worked through.

## The star field is sized to its own travel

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

Composing that window at the origin is the same as drawing the whole star bitmap
at `(-dx, -dy)` and clipping, which is what the port does.

`cStars::vf5` is the same routine again with the same constants, confirmed rather
than assumed. It is filtered to phases 1 and 2, and `cTDiss::Spawn`'s dead-store
pair leaves the phase at 3 for the whole life, so it never runs.

## Two clocks, and neither is the one the port was looking for

The scene clock advances at exactly 1.0x wall-clock. `cTime` is a signed long at
`+4` holding a second offset from the real system clock, and nothing anywhere
multiplies or accumulates it; every accessor is `unixtodos(dostounix(now) +
offset)`. What the original varies is the origin, through `cTime::SetTo`
(`seg25:0794`), which recomputes the offset so that "now" reads as a requested
month, day and time. There is no scene-seconds-per-real-second constant to find.

The frame rate is a separate clock and it is not `EngineTick`. `cArt::Idle`
(`seg23:103B`) calls `MMSYSTEM.timeGetTime`, subtracts the last accepted frame's
stamp from `DS:0x8A82`, and returns unless `cmp ax, 0x3e` passes: **62 ms**.
`EngineTick` (`seg25:04C7`) is `GetTickCount() >> 4`, so 16 ms, and it paces
`cFireFly` and the cycling interval -- but the cycling interval is a literal 1
tick, so the 62 ms gate is what actually limits band rotation.

Nothing in the binary sets a frame timer. The single `SetTimer` belongs to the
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
rather than reads. It picks the nearest palette entry to (0,0,255) each frame.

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
the cross-check that the constant is deliberate.

Two guards sit in front of it. `+0x24` holds the last per-mille value and `+0x26`
the last index, and Move returns early if either is unchanged, so the point list
is only re-read when the index actually moves.

The rect is then **centred** on the point (`cRect::CentreOnPoint`, `seg16:140C`),
where this port drew from the corner. That is the same centring `cCycOver::Build`
does, and between them it covers August's 8432 events, June's fairies and July's
fireworks.

`cTOver`'s mode 3 paths are a different class and its own walk has not been read,
so those stay on the port's constant-speed interpolation, which is a display
choice rather than a transcription and is marked as such in the source.

## The month's constants now come out of the binary

`tools/kinds.py` used to lift only `cTOver::Load`'s placement mode. Every arm
hands its new object to exactly one call and that call is where the month's
constants live, so the tool now decodes the whole argument list for every arm,
through capstone rather than a byte pattern, following the closing jump for the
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
after the rewrite, which is what keeps `lw_check`'s cross-check meaningful. One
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
which is `cCycOver::OnCycleGone`, which nulls `+0x1C`/`+0x1E` and nothing else.
So retiring a band is a weak back-pointer going null. It is not ownership, and it
is not a death signal: the effect notices on its next Step and stops there.

## The cycling rate is not a setting, it is arithmetic

`cColorCycleInfo::Advance` (`seg22:0F75`) adds `rate` to an accumulator once per
call and steps the band by one whenever it reaches `0x1333`, subtracting it. One
call happens per accepted frame; `cArt::Idle` accepts a frame every 62ms of real
time; and the scene clock runs at 1.0x real time. Those three facts together make
the whole thing a function of the clock:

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
band lives, and its 140-143 rate 1689 band is born at scene time zero and lives
one continuous stretch of 483,883 frames, eight and a quarter hours, across six
set changes. Measuring its phase from the current set's install restarted it at
each of them. Every reader of a band offset was wrong with it, because the
cCycOver family is *defined* by the offset: October's ghosts, July's fireworks
and February's twinkles all came up at moments the engine never put them at.

`lw::CyclingTimeline` runs that state machine and records each band's birth, stop
and removal frame, so the phase is a closed form of the frame number and
`FindBandByEndpoint` becomes a question about the frame the effect spawned on
rather than about now, which is what the engine asks.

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

`cCycleEventList::SetAt` had a transcription defect of its own. The walk keeps
the last entry at or before `t`, and when there is none it falls through to the
entry it stopped on (`seg22:0B62`), so a time before the first schedule entry
gets the *first* set and not "no set". The port returned 0xFFFF and installed
nothing.

The event half of `SeekTo` is a gate rather than a pump. It drops every live
effect through `vtable[+0x24]`, then walks the event list re-spawning each one
whose `ev.time + ev.arg > now` (`seg15:1D91`) and stopping at the first event
later than `now`, which it remembers for the pump. There is no twenty-second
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
(`seg3:0000`) never reads it: the whole function touches only `[bp+6]`, the
surface, and `[bp+0xa]`, the rect. It fills with a fixed
`CreateSolidBrush(0x00FF0000)`, a pure blue COLORREF.

So the four authored values -- 136, 152, 190 and 232 -- are dead. They are
exactly the kind of constant that looks like a reading and is not, and this port
used them for one pass on the grounds that 152 in May is a warm lamp white and
that is obviously what the artist meant. It is not what the code does.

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

`lw::Lcg` is `rtl_rand` (`seg1:1197`) and `RandomBelowImpl` (`seg5:1B89`), and it
is checked against the documented Borland sequence: from seed 1 it produces
346, 130, 10982, 1090, 11656, 7117, 17595, 6415, 22948, 31126, which is what the
runtime is known to produce and what the transcription gives.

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
order, maximum overlap -- an arrangement `RandomBelow(4)` would essentially never
produce, and it read on screen as an obviously artificial tiling. The sequence
gives 0, 0, 1, 0, 1, 0, 2.

### The position in the sequence, as it used to stand

`cArtFile::LoadRandomPoint` picks through `RandomBelow` (`seg5:1AE0`), which is
`rand() * n / 0x8000`, and `rtl_rand` (`seg1:1197`) is the Borland LCG:

    seed = seed * 0x015A4E35 + 1
    return (seed >> 16) & 0x7FFF

The seed lives at `DS:0x8DD0`, is **1** in the image, and `srand` is never
called. So the sequence is fixed and known, and the claim this file used to carry
-- that the engine's randomness cannot be reproduced -- is wrong.

What is not available is the position in it, and the reason is now exact rather
than vague. `RandomBelow` has **three** call sites in the whole image:

```
seg20:0417  cSStar::Load, choosing the sprite when the object has no span
seg24:0A64  cArtFile::LoadRandomPoint,     called only from cSStar::Load
seg24:15A4  cArtFile::LoadRandomPointInto, called from cTOver::Load mode 3
```

Nothing else in the program calls `rand()`. So the position in the sequence is
exactly the number of `cSStar::Load` and mode-3 `cTOver::Load` calls since the
process started, and since the seed is 1 in the image and `srand` is never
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
That reduces the machine to a pair of step counts on the band's own timeline: the
first step at or after the spawn that is congruent to the trigger, and that step
plus one whole extent. October's four ghosts a night are 110 frames each, which
is one revolution of the 24-entry band at 199-176 rate 1074, or 6.8 seconds.

This is what put July's fireworks on screen. Half of July's kind 28 events carry
a negative `arg`, so under the expiry rule they were dead on arrival and the port
drew nothing; under the rule the class implements the other half each burst for
one revolution of band 133, about two seconds. An earlier note here said all 278
were negative, which a count does not support: it is 139 negative and 139 zero,
and the negative ones are the previous day's copies that `PumpEvents` filters
out. See "A negative arg means the event never runs" above.

A burst is not a static sprite either. Object 7100 is a path painted as an index
ramp across the band, so the rotation walks the bright colour along it: a rocket
climbs from the castle, arcs over and opens into a starburst. The same trick
carries October's ghosts, which are 56x108 and 70x106 trails over indices 178 to
212 and spiral up the tower over one revolution of the 24-entry band at 199-176
rate 1074, 6.8 seconds. Nothing in either class moves; the palette does.

An effect whose key matches no band in the live set never appears at all, because
`FindBandByEndpoint` returns null and Build discards it. That is a scene whose
cycling schedule has moved on, not an error. The question is asked at the moment
the effect spawned: three of July's kind 28 objects at 20:00 on the 4th find
band 133 and two find nothing, because their events name keys 193 and 175 and
neither is live then. If the band is retired later, `cColorCycleInfo`'s
destructor nulls the effect's back-pointer through `OnCycleGone` and the effect
dies on its next Update.

## The sky stencil, and the moon that was drawn twice

Two defects showed up as one symptom: sky effects painted over the whole frame,
and a large soft disc dragging along behind the moon.

**The disc was the moon's own glow, drawn a second time in the wrong place.**
January's kind 38 objects are 125x125 and 157x157 radial gradients with a hole
at the centre, which is the halo the moon wears. Kind 37 and 38 were being added
to the moon list, which walks the month's section 4 arc, **and** falling through
to the generic overlay path, where the fallback placement put a second copy
wherever it happened to resolve. Two moons: one travelling correctly, one halo
parked mid-frame. cMoon now returns from Place, because moons_ owns it.

**The stencil is the month's own bitmap at base id plus two.** Every month's vf7
loads section 0 record `month*1000 + 2` into `cMonth+0x44`, and it is 1bpp and
exactly backdrop-sized. `cStars` (`seg20:0AB2`), `cCloud` (`seg7:090A`), `cMoon`
(`seg16:0AE6`) and `cTMOver` (`seg21:1C9B`) all reach back through
`cGraphic+0x08` and blit it into their scratch before the scratch reaches the
screen.

The sense of it is the opposite of what this port's header used to claim, and it
is settled by measurement rather than by reading the blit. On January's 1002:

    bit clear   7,340 px (4.7%)   mean luma 174   sd 19   mean row  36
    bit set   149,290 px (95.3%)  mean luma  69   sd 71   mean row 236

The clear side is bright, smooth and near the top: it is the sky between the
mountains and the trees. The set side is dark, varied and spread over the whole
frame: it is the scene. So an effect draws where the bit is **clear**, and the
4.7% is genuinely how much sky this scene has.

That figure is why the defect was easy to miss in a still. Unmasked, the star
field covers the frame and reads as a slightly noisy night; masked, it is a
scatter of stars in the gaps, which is what the artist drew the stencil for.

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

**cTDiss had no placement rule, so every full-scene weather sheet was dropped.**
`cTDiss::Spawn(id, now, minutes, mode)` carries its own mode as the fourth
argument, numbered differently from `cTOver::Load`'s: 1 is a section 8 point at
the id the arm passes, 2 is a section 4 list at the event's param, and 3 is the
origin. Mode 3 is how a 345x454 sheet is placed, and it is what snow, rain and
the storms are made of. January's kind 9 is `Spawn(ev+0x0E, now, 5, 3)`: the
event's obj is a 345x454 bitmap that is 13% non-zero, and it is the snow.

A bug of my own sat behind that one. The helper reading arguments out of
`kinds.hpp` counted *numbers* rather than commas, so it read
`Spawn(ev+0x0E, now, 5, 3)` as though its first argument were 5 -- the ramp
length in minutes -- and every sheet then tried to load bitmap 5, failed, and was
dropped for having no image. It only worked at all because the arms it had been
tested against, `cStars` and `cSStar`, pass numbers in every position.
