# v02 "Stub" — variant notes

## Concept

**Tear-off stub.** A portrait ticket/calendar stub (16×24 on a 32 grid) torn in two by one
bold zigzag tear that runs edge to edge across its width. The upper piece is the stub body,
the lower strip is the torn-off stub. The tear is the whole logo: no perforation dots, no
floating pieces, no extra marks — one object, one cut.

## Rework log (after orchestrator critique, 2026-12-16)

The first round of this variant was a landscape stub with the top-right corner torn off and
the torn corner floating free of the page. Critique: it read as an abstract flag/blob, the
tear was not legible as a perforation tear, and at 16 px it was mush.

What changed and why:

- **Corner tear + floating piece → full-width zigzag tear.** A corner cut with a detached
  triangle has no anchor object; at small sizes the gap collapses and the shape reads as a
  flag. A tear that crosses the full width keeps the rectangle silhouette intact in every
  version, so the object stays a stub at any size.
- **Landscape → portrait (16×24).** Portrait reads as a calendar page / ticket stub; landscape
  read as a generic coupon.
- **Straight stepped gap → sawtooth zigzag.** The constraint allows "3–5 perforation dots *or*
  a clean zigzag" on the tear edge. Dots were tried first (round 1 rework, variant A): at 16 px
  the dots became noise inside the body and the tear still read as a clean stepped slot. The
  zigzag edge survives 16 px as a jagged band in the silhouette and survives squint as
  "rectangle + diagonal tear", which is the test that matters.
- **Verified:** 16 px raster (nearest-neighbour upscale), 32/64/96 px, white-on-black and
  black-on-white, round crop, and a 5 px Gaussian squint of the 256 px mark. All pass.

## Files

| File | Content |
| --- | --- |
| `mark.svg` | symbol only, 32×32 viewBox |
| `wordmark.svg` | "happenings", hand-drawn lowercase, 178×40 viewBox |
| `favicon.svg` | same silhouette as the mark (no simplification needed; it holds at 16 px) |
| `lockup.svg` | symbol + wordmark, 224×48 viewBox |
| `preview.html` | static sheet: primary, dark, size test, colour, lockup, tab mock |

All geometry uses `fill="currentColor"`; no gradients, no shadows, no embedded fonts.

## Construction

- Grid: 32×32. Stub rectangle x8–24, y4–28. Tear: sawtooth, teeth 2 units wide, 1.5 deep,
  baseline descending left→right (y16→y20 top piece, y18.5→y22.5 bottom piece); vertical gap
  between the pieces is a constant 2.5 units.
- The mark's bbox sits inside a circle of radius 14.4 about the centre, so round crops and
  circular favicons never clip it.
- Wordmark grid: baseline y28, x-height y14–28, ascender y2, descender y38, stroke weight 4.
  Round bowls (a, p, e, g) are true circles; h, n, i, s are straight-stroke. Custom detail:
  both `p` descenders end in a 45° cut, echoing the tear angle.

## Colour

- Primary ink: `#111111` on white / white on `#111111`. The black & white version **is** the logo.
- One accent ink: vermillion `#F04E23` (flyer/photocopy energy). Used for the mark alone or
  the whole lockup on dark grounds.
- No support colour.

## Font note

The wordmark is fully hand-drawn as paths (no font dependency), which keeps it safe to licence
and lets the 45° `p` cut stay. A dafont face was considered and rejected on licensing/coverage
grounds: the dafont copies of Anton, Oswald and Chewy are demo/personal-use only, and the one
properly free face (Bebas Neue, OFL) has no true descenders in its lowercase. If a font-based
wordmark is ever wanted, pick an OFL face with real descenders and re-cut the `p` tails.

## Stress-test checklist

- [x] 16 px raster, light and dark
- [x] 32 / 64 / 96 px
- [x] squint (Gaussian blur of 256 px): rectangle + diagonal tear
- [x] round crop / knockout
- [x] lockup at 60 px and as a 16 px favicon in a tab mock