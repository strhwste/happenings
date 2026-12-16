# V11 — “Sidewalk” (refinement of V10)

The A-frame sandwich board: the foldable sign cafés and venues kick out onto the
pavement. It says *we are open, come in, here is what’s on tonight* — exactly what
Happenings is. V10 kept the concept but the owner’s verdict was: “Sidewalk is a good
idea but not well executed.” V11 keeps the concept and re-executes it as an **object**,
seen in 3/4 view.

## Idea in one sentence

A venue’s A-board standing on the pavement at a three-quarter angle: the poster panel
faces us with chalk on it, the hinge ridge spans the top, the second panel shows its
edge behind, and both feet rest on a solid contact line.

## Changes vs V10 (and why)

1. **“Reads as a plain letter A or tent” → now reads as an object.**
   - The mark is no longer a symmetric front view. The whole sign is built from a 3D
     model (two panels hinged at the top, splayed front/back) projected with an
     orthographic camera (yaw 16°, pitch 9°), then given a 2° tilt for life.
   - The second panel is drawn as the front panel translated right/up (offset mode),
     so its visible edge is a **constant-width band** rather than V10’s tapered wedge —
     a taper is what made V10 read as a cast shadow. A narrow fold slit (1.3 units,
     starting just below the ridge) separates panel from band so the band reads as a
     *second board*, while staying connected at the hinge (the fold is at the top).
   - The hinge is a filled **ridge plate** with square ends overhanging both panels
     (V10’s rounded cap read as a handle/roll-top).
   - **Feet on a ground line:** each foot gets a solid contact pad (a thin slanted bar
     parallel to the foot edge). Solid shapes, no gradient. The two pads sit at
     different heights, which is the receding ground plane.
2. **“Empty poster face” → chalk content.**
   - The facing panel carries: one long chalk stroke, one medium stroke, one short
     stroke, and one small solid date block (a tilted square chip). All abstract,
     no lettering. Stroke hierarchy (4.0 / 3.0 / 3.0 units at mark scale) keeps the
     “title, then lines, then date” reading at 64 px and above.
3. **“16 px fusion” → separate favicon geometry.**
   - `favicon.svg` is hand-drawn on a 16×16 grid, not a downscaled copy of the mark:
     no fold slit (it would vanish and muddy the band), one heavy chalk dash instead
     of three strokes, thicker ridge and pad. Verified at 16 px on white and black,
     ×6 nearest-neighbour zoom, and inside a round crop (all ink within r ≈ 7.8 of
     the 8-unit centre).
   - The main mark also stays crop-safe: every silhouette point is within r ≈ 27.5 of
     the 32-unit centre of the 64 box, so a full-bleed circular crop clips nothing.
4. **“Loose lockup” → optical alignment.**
   - The wordmark’s baseline sits on the mark’s foot-contact line: mark and wordmark
     stand on the same ground. The wordmark’s ascender tops level with the ridge.
   - Gap between mark ink and wordmark ink = 12 units = 0.75 × the wordmark x-height
     (capped at 1× x-height; V10 used ~1× and still felt loose, so we go tighter).
   - Wordmark scaled to x-height 16 units against the 64-unit mark.

## Construction notes

- `mark.svg`: 64 × 64 viewBox, `fill="currentColor"`, solid fills and solid strokes
  only (no gradients, no shadows, no glow). Paths: back panel (with face hole and
  fold slit as evenodd subpaths), foot pads, front panel (with face hole), ridge
  plate, three chalk strokes, date block. Few anchor points per shape.
- Projection helper used to derive coordinates (kept out of the deliverables); the
  shipped SVG is plain path data.
- `favicon.svg`: 16 × 16 viewBox, same vocabulary, bolder cuts.
- `wordmark.svg`: hand-drawn letterforms, see below.
- `lockup.svg`: mark + wordmark, horizontal, viewBox `0 9 245 70`.

## Palette

- Primary: black `#111111` on white `#ffffff` — the real logo.
- Reversed: white on `#111111`.
- Colour version: exactly one ink, **“riso pink” `#F0388B`** (gig-flier energy, riso
  print). Not purple, not indigo, not cream+terracotta. Never two support colours.
- Preview sheet background: neutral `#f5f0eb`.

## Wordmark / font notes

- **No font is used.** Every letterform in `wordmark.svg` and `lockup.svg` is a
  hand-drawn vector path (chunky round-cap marker skeleton on a 60-unit x-height,
  with a small per-letter baseline wobble). There is therefore no third-party font
  licence to state; the letterforms are original work in this variant directory.
- Custom details (≥1 required): the **“i” dot is a tilted solid square chalk chip**
  (echoing the mark’s date block), and the **“g” tail is cut angular** instead of
  curved. Both are hand-placed paths.
- If a font-based route is ever preferred, the equivalent free choice would be a
  marker face such as Permanent Marker (SIL OFL 1.1) outlined to paths — but the
  shipped wordmark needs no licence disclaimer because it is drawn, not converted.

## Verification performed

- Raster renders at 256 / 64 / 32 / 16 px on white and on black (rsvg/cairosvg).
- Squint test: 256 px render under heavy Gaussian blur — the board mass, ridge and
  face still read as one object.
- Round-crop test: circle mask at full bleed; mark and favicon both unclipped.
- 16 px nearest-neighbour zoom on both grounds; favicon cut confirmed legible
  (ridge / face / dash / pad), full mark confirmed to degrade gracefully.
- Lockup checked at 40 px and 80 px header sizes on white and black.

## Files

- `mark.svg` — symbol only, 64 × 64, `currentColor`.
- `favicon.svg` — 16 px-optimised symbol (16 × 16 grid, single chalk dash).
- `wordmark.svg` — “happenings” only, hand-drawn paths.
- `lockup.svg` — mark + wordmark, horizontal.
- `preview.html` — static sheet: big mark, reversed, size row, colour, round crop,
  header lockup, fake favicon tab. No JS, no animation, no external resources.