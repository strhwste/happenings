# v06 — Open Door

**Concept name:** Open Door

**Idea:** A solid venue doorway with the brand initial “h” cut out of it as negative space —
the letter of “happenings” stencilled onto the door, so the entrance itself carries the name.

## Construction

- `viewBox 0 0 64 64`, single path, `fill="currentColor"`, `fill-rule="evenodd"`.
- Doorway silhouette: straight jambs `x14..50`, semicircular head (r22, centre 32,26),
  flat threshold at `y55`. Flat bottom + straight jambs keep it a door, not a headstone.
- Negative cut (the ONE custom decision): a blocky lowercase “h” (`x24..40`, `y16..40`,
  stems 5u, counter 6u wide, open at the bottom) punched out with evenodd.
- Everything fits inside a 60-unit circle (worst corner ≈ 29.2u from centre), so the round
  avatar crop never clips the mark.
- Wordmark: ten letterforms drawn as hand paths on a 10u-stroke grid (x-height 40, ascender
  to y6, descender to y94). The `i` dot is a plain square — no bolt anywhere in the system.
- Lockup: mark scaled 1.5×, optically centred against the wordmark, 28u gap.

## Rework log (2026-12-16)

The first round used a lightning-bolt negative cut. Orchestrator assessment: the bolt is the
most generic “energy” symbol in the set, a cliché rather than a decision, and it fights the
doorway story. Three replacement candidates were built and raster-tested (256 px + Gaussian
squint blur, 64/32/16 px on white and on black, round crop):

| candidate | squint 256 | 16 px | verdict |
| --- | --- | --- | --- |
| a. “h” lettermark-in-portal | reads “doorway + h” cleanly | “h” legible, stems ≥1 px | **winner** |
| b. ticket-shaped cut | notch pair dominates, reads spool/bowtie | collapses to a white blob | rejected |
| c. solid light-spill bars at the base | reads as fringe/legs under a slab | teeth at the base, mark looks shoddy | rejected |

(a) won because it is the only candidate whose detail survives 16 px *and* the squint test, and
because it is a genuine brand decision: the portal carries the initial, no stock symbol.
Earlier rounds also rejected: legs/passageway variants (read “worse”, trouser-like), curtain
variants (read trousers / eyebrows), knob-and-step variants (read button-on-monolith / pedestal).
The flat-bottom doorway with the “h” cut is the surviving silhouette.

## Palette

- Ink (black & white version): `#201a15` on paper `#ffffff` / `#f5f0eb`.
- Main colour (colour version only): poster red `#e04a23`.
- Dark ground: mark `#e04a23`, wordmark paper `#f5f0eb`.
- No gradients, no shadows; spill/light is not represented — solid shapes only.

## Font notes

No font is used. The wordmark is fully hand-drawn as SVG paths (brief prefers custom
letterforms; nothing depends on system fonts). A dafont face was considered and deliberately
not embedded: most dafont licences are personal-use only, which is not safe for a brand logo;
if a typeface is ever wanted, an OFL-licensed face converted to paths is the compliant route.

## Files

- `mark.svg`, `favicon.svg` — symbol only, currentColor.
- `wordmark.svg` — “happenings” alone.
- `lockup.svg` — horizontal lockup.
- `preview.html` — static sheet (black/white, dark, sizes, colour, round crop, header lockup, tab mock).