# LVNGWRLD.SCR: disassembly and C++ port

`LVNGWRLD.SCR` is the Living Worlds screensaver from *Seize the Day*: a 16-bit
Windows 3.x NE executable, 268,288 bytes, built with Borland C++ 4.5 against
`BC450RTL.DLL` and Borland's `BWCC` custom controls. It carries the art engine
that reads `.ART` plug-in files.

Everything here was derived from the binary. Nothing is carried over from any
other analysis.

The port record is four documents: this one for the binary and the class model,
[FORMAT.md](FORMAT.md) for the `.ART` sections and their readers, [SCENE.md](SCENE.md)
for how a frame is composed, and [FINDINGS.md](FINDINGS.md) for what reading the
binary turned up.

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

The build carries Borland RTTI, so the class model is read, not guessed.

A `__tpdsc__` record is laid out:

```
+0x00  u16   sizeof the object
+0x02  u16   kind, always 3 here
+0x04  u16   offset of the class name, relative to the record
+0x0A  u16   offset of the base-class slot; a relocation there points at the
             base class's descriptor
+0x1A  u16   inheritance depth including this class
+0x1E  far*  destructor
+0x24  u16   total record length; records are emitted contiguously
```

The name offset at +0x04 is the signature used to find them, because it is the
only field whose value is fixed by the record's position. All 59 descriptors
parse consistently.

Vtables sit in `DGROUP`:

```
+0x00  far*  the class's __tpdsc__ record
+0x04  4 bytes of Borland bookkeeping
+0x08  virtual slot 0, then one far pointer per slot
```

The object's stored vptr points at slot 0, so it reads as `vtable + 8`. Slot 2
is the destructor, which the descriptor also names, so descriptor-to-vtable
matching is exact, with no heuristic. That yields 59 classes and 283 named
virtual methods.

Objects are `cObject`-rooted: two bytes of padding then the near vtable offset
at +2. Every field offset in the disassembly is therefore four higher than the
corresponding offset in this port.

## Transcription status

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

One quirk is reproduced, not smoothed over. `cHandle::SetSize` at `seg6:00B8` passes
the full 32-bit request to `GlobalAlloc` but pushes a hard zero for the high
word on the `GlobalReAlloc` path, so growing an already-allocated block past
64K silently resizes it to `bytes & 0xFFFF`. `tests/check.cpp` pins this.

**`cList`** (size 12) and **`cWorkList`** (size 14). `cList` allocates its
backing store in slot 1, not in the constructor, because the 16-bit build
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
records are 10, the directory sits at odd file offsets: the format is
packed, with no alignment anywhere.

This is checked, not asserted. `tools/artinfo.cpp` drives the ported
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
`Init` are named; everything else is explicit padding, never a silent gap.

**`include/lw/engine.hpp`** declares all 59 as C++ classes deriving from the
right base, with the recovered fields, the sub-objects each owns typed
correctly, the binary size, and the address of every virtual slot it declares.
Twenty-three are hand-written elsewhere because their methods were read; the
other thirty-six are generated and carry **no methods**, so a class whose
behaviour has not been transcribed has nothing to call.

Field recovery is mechanical. Borland compiles `Init` as a chain of immediate
stores through `es:bx`, one per member, after delegating to the base, so
`tools/fields.py` decodes offset, width and default for every field a class
defaults. `Construct` allocates the owned sub-objects, and the far pointer is
stored right after the allocation, which pairs each `new` with the field it
lands in and therefore types the pointer.

That names 735 of the 2051 bytes of class-declared storage. The rest are fields
a constructor sets from an argument and never defaults, so `Init` never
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
and validated. Still open: what the events *do*, in `cMonth` slots 6 to 10 and
the fifteen effect classes, where the weather, fireflies, fireworks, sprites and
one-shot overlays live.

The end-to-end proof is `tools/artshot.cpp`, which drives the ported
`cArtFile` -> `RleDecode` -> `cColorTable` chain and writes a PNG:

```sh
./build/artshot LVNGWRLD.ART 6000 6000 out/jun.png   # 345x454 at 8bpp
./build/artshot LVNGWRLD.ART 1000 1000 out/jan.png
```

Both produce the original artwork.

## Declared but not transcribed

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
slots, so the per-scene behaviour lives entirely in virtual methods, not in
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
