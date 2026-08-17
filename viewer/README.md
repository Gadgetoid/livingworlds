# Viewer

SDL3 and Dear ImGui front end. Everything on screen comes out of `lw::Scene`,
the same code `artrender` uses. This is a window onto the port, not a second
implementation of it.

## Build

Needs SDL3. Dear ImGui is fetched at configure time. The rest of the tree builds
without either, and `cmake` skips the viewer when SDL3 is absent.

```
brew install sdl3
cmake -S . -B build && cmake --build build -j
./build/lwviewer /path/to/LVNGWRLD.ART [month]
```

It opens on the current month, day and time. So did the original:
`SceneTimeOfDay` (seg25:051D) reads the system clock and adds the cTime offset
at +4. Only the preferences dialog ever writes that offset. Pass a month
to override the scene while keeping today's time of day.

## Timeline

Two strips under the scene, both scrubbable. The upper one is the whole month.
The lower one is a window into it: wheel zooms about the cursor, and the
`1h`/`6h`/`1d`/`Month` buttons jump. A box on the upper strip shows where the
lower one is looking.

Three rows on each:

- The **day and night band** is `Scene::ColorCurve`. That is the mean colour of
  the month's base bitmap under its palette timeline, weighted by how many
  pixels each index covers. It comes out of the file, not out of a curve fitted
  to a clock.
- The **moon bars** are the spans of the cMoon effects the month spawns.
  January has 22, October 32, July none.
- The **markers** are the month's Time Travel Tips, section 9. Hover one for the
  title and the time. A tip that names a range gets a bar across the band.

Month changes crossfade over 0.8s. That is an addition. `cFerrari::vf4`
(seg10:0274) deletes the live cMonth and constructs the next from a jump table,
then `cMonth::Start` seeks it. Nothing in the engine fades between scenes.

Running past the end of a month advances to the next one.

## Keys

Space toggles Run. Left and Right step a minute, with repeat, so holding one
scrubs.

## Panel

**Playback** holds Run, System clock, Time scale and the three jump buttons.
System clock pegs the scene clock to the wall clock, the way the original ran.

**Display** holds the upscaler, CRT and the FPS overlay.

**Smoothing** holds Motion Supersampling, Feather, Blend keys and Blend cycling.
Every one of them is an addition, so each carries a tooltip saying what it buys.

**Palette** is the live 256 entries as drawn, with the cycling bands rotated in
and boxed. The boxes are the live list at this frame, which the current
section 2 set does not determine. A band survives a set change whenever its low,
high and rate are unchanged. January's 140 to 143 runs for eight hours across
six sets.

**Debug** appears only in a Debug build. It carries the Overlays and Key step
fix switches, an exact-time entry, the cycling set and band counts, the seek
time, and the list of what the last Compose drew.

There is no cycling-rate setting. Two have been tried and both were the same
mistake. A band offset is a function of the frame number, so driving it off
anything else desynchronises the palette from the effects that live by an
offset. An October ghost then lingers for scene-minutes and drags across a
palette keyframe into daylight colours. Above 1x the cycling aliases, because a
real fast-forward would.

There is no blend-motion setting either. `Scene::RenderAveragedMs` exists and
`artrender`'s lapse mode needs it, but averaging sub-frames buys the viewer
nothing. It is a no-op at 1x, where the 62ms span holds one engine frame. Above
that it averages the palette cycling across unrelated band offsets and smears
January's smoke. Motion Supersampling fixes the position outright where this
only averaged over it.

## Upscale and fit

**Upscale** picks a pixel-art scaler: Scale2x/3x, Eagle, the SaI pair, xBR
2x/3x/4x, or Nearest for none. They matter because the art is dithered
everywhere for its gradients, and a nearest upscale magnifies the dither with
everything else. The interpolating ones blend it, so Super2xSaI is the default. The
edge-preserving ones keep it, which suits some art.
Carried over from the SEIZE4DosBox viewer.

**CRT** is a beam softening plus a highlight bloom. It runs *after* the
scaler. That order matters: the scalers compare pixels for exact
equality, so anything that softens the image first defeats them.

There is no fit-filtering setting. The scene is placed in physical pixels while
the window is sized in points, so the natural fit lands a couple of per cent off
a whole number. Nearest then doubles some pixel rows and not others. Linear
softens the lot. The fit is floored to a whole number wherever the window can
hold one, and nearest is used there. Linear comes in only below 1:1, where
nearest aliases badly.

## CRT

Gone from it, and why:

- **barrel distortion and vignetting** model tube geometry. The original ran in
  a window, so there is no tube for them to act on
- **the aperture grille and scanlines** need the output grid to be the display's.
  Here it is whatever the scaler left, at an arbitrary pitch, so the stripes read
  as an artefact instead of as glass
- **gamma and brightness** paid back what the grille and scanlines took. With
  those two gone there is nothing owed

What is left is the beam spot and a highlight bloom. The spot is sized as a
fixed fraction of an *original* pixel, so it stays the same softening however far
the image has been magnified.

The bloom is a separable Gaussian. A box blur is a square kernel, so under one
every highlight bloomed into a rectangle.

Where the highlights start is a property of the frame, not a constant. Measured
over this art, mean linear luminance runs about 0.002 at 2am and 0.10 to 0.39 at
midday. A fixed threshold that picks a lamp out of the dark picks out half a
daylit scene, and the frame lifts and goes milky.

The knee tracks the frame's mean, and the highlight term is renormalised above
it, so the brightest things still bloom at full strength instead of being scaled
down with the midtones. Eye adaptation, without the lag. The multiplier is
gentle: a daylit snow scene looks better for the bloom softening it, and a knee
aggressive enough to flatten midday flattens that too.

All of it runs in linear light. The channel order is the texture's, ABGR8888
with red in the low byte. That matters here and not in the scalers, because the
luminance weights are not symmetric.

Cost is the two separable blurs, so both are split across cores by row with the
clamped edges peeled out of the inner loop. Nearest plus CRT is about 2ms.
Super2xSaI plus CRT is about 6ms. xBR 4x, which is 1380x1816, is about 32ms.
