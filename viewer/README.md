# Viewer

SDL3 + Dear ImGui front end. Everything on screen comes out of `lw::Scene`, the
same code `artrender` uses, so this is a window onto the port rather than a
second implementation of it.

## Build

Needs SDL3; Dear ImGui is fetched at configure time. The rest of the tree
builds without either, and `cmake` skips the viewer when SDL3 is absent.

```
brew install sdl3
cmake -S . -B build && cmake --build build -j
./build/lwviewer /path/to/LVNGWRLD.ART [month]
```

## Panel

- **Scene**, **Day**, **Hour/Minute/Second** — position in the month, on the
  original seconds-since-day-1 timebase that sections 3, 6 and 7 are authored on
- **Run**, **Time scale**, **Follow system clock** — the last is how the
  original ran, with the scene clock pegged to the wall clock
- **Event overlays** — off leaves the base bitmap under the palette and cycling
  paths, which is what to look at when checking those
There is deliberately no cycling-rate setting. Two have been tried and both were
the same mistake: a band offset is a function of the frame number, so driving it
off anything else desynchronises the palette from the effects that live by an
offset, and an October ghost then lingers for scene-minutes and drags across a
palette keyframe into daylight colours. Above 1x the cycling aliases, because a
real fast-forward would.
- **Blend keys** / **Blend cycling** — two different smoothings, both
  departures from the engine. The first interpolates between the palette
  keyframes that carry day into night, which is what
  `cMonth::BuildPaletteForTime` does; off, it snaps to the key behind, which is
  useful for seeing which one you are on. The second interpolates across a
  single step of a cycling band, which the engine never does: it steps by whole
  entries, so a slow band visibly clunks
- **Palette** — the live 256 entries as drawn, with the cycling bands rotated
  into them and boxed. The bands are the live list at this frame, which is not
  the same as the bands of the current section 2 set: a band survives a set
  change whenever its low, high and rate are unchanged, and January's 140-143
  runs for eight hours across six of them
- **Event list** — what the last Compose actually drew, by kind, object and slot

## Upscale and display

The panel has three controls for this and no more.

**Upscale** picks a pixel-art scaler: Scale2x/3x, Eagle, the SaI pair, xBR 2x/3x/4x,
or Nearest for none. They matter because the art is dithered everywhere for its
gradients and a nearest upscale magnifies the dither with everything else. The
interpolating ones blend it -- Super2xSaI is the default for that reason -- and
the edge-preserving ones keep it, which is sometimes what you want. Carried over
from the SEIZE4DosBox viewer.

**CRT** is a subtle beam softening and a highlight bloom, and nothing else. It
runs *after* the scaler, which is not a detail: the scalers compare pixels for
exact equality, so anything that softens the image first defeats them completely.

**Linear fit** is how SDL fits the texture to the window.

**Blend motion** averages the sub-frames an output frame actually spans. Engine
positions are integers -- cMoon interpolates its arc per mille and truncates --
so at speed the moon visibly stair-steps a pixel at a time diagonally. Averaging
turns that into the blend a long exposure would give. Faithful either way, since
the engine really does step, so it is a choice rather than a fix.

## CRT

Gone from it, and why:

- **barrel distortion and vignetting** model the geometry of a whole tube, and
  this was a windowed screensaver, so they had nothing to act on
- **the aperture grille and scanlines** assume the output grid is the display's,
  and here it is whatever the scaler has left it as, so the stripes land at an
  arbitrary pitch and read as an artefact rather than as glass
- **gamma and brightness** existed to pay back what the grille and scanlines
  took, and with those gone there is nothing to pay back

What is left is the beam spot, sized as a fixed fraction of an *original* pixel
so it stays the same softening however far the image has been magnified, and a
highlight bloom.

The bloom is a separable Gaussian. It was a box blur, which is a square kernel,
so every highlight bloomed into a rectangle.

Where the highlights start is a property of the frame rather than a constant.
Measured over this art, mean linear luminance runs about 0.002 at 2am and 0.10 to
0.39 at midday, a factor of a hundred and more, so a fixed threshold that picks a
lamp out of the dark picks out half a daylit scene and the whole frame lifts and
goes milky. The knee tracks the frame's own mean and the highlight term is
renormalised above it, so the brightest things still bloom at full strength
instead of being scaled down with the midtones. Eye adaptation, without the lag.
The multiplier is gentle on purpose: a daylit snow scene looks better for the
bloom softening it, and a knee aggressive enough to flatten midday flattens that
too.

All of it runs in linear light, and the channel order is the texture's --
ABGR8888, red in the low byte. That matters here and not in the scalers, because
the luminance weights are not symmetric.

Cost is the two separable blurs, so both are split across cores by row with the
clamped edges peeled out of the inner loop. Nearest plus CRT is about 2ms;
Super2xSaI plus CRT about 6ms; xBR 4x, which is 1380x1816, about 32ms.
