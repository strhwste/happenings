# V11 — Sidewalk sign (refinement of v10)

Same concept as v10 — an A-frame sandwich board, flat front view — rebuilt so the
four weaknesses called out in review are fixed. Everything is solid fill,
`currentColor`, no gradients.

## What changed against v10

1. **No longer reads as a letter A / tent.**
   v10's panel tapered from a 27-wide top to a 54-wide bottom (ratio 0.42 = letter
   A). Here the hinge cap is a 44-wide bar overhanging a 36-wide panel top
   (top:feet ratio 0.69), so the silhouette reads as *board on kicked legs*, and
   the wide cap block marks the hinge, not an apex.
2. **The face is no longer empty.**
   Poster face carries chalk content: a solid date-block square plus two stroke
   lines of different lengths (an event list, not text).
3. **Cap survives 16 px.**
   The cap is a separate bar, wider than the panel with a visible step on both
   sides, so it never fuses into the body. The favicon cut thickens it further
   (7 units vs 6) and reduces the face content to one chunky stroke; verified
   with nearest-neighbour zoom at 16 px (cap, face hole, leg gap and ground all
   read as one object).
4. **Lockup spacing is rule-based, not eyeballed.**
   Gap between mark and wordmark = exactly the wordmark x-height (26 units at the
   lockup scale); the wordmark's x-band is centred on the mark's optical centre
   (y = 31.5 of the 64 box). v10 had a 24 gap against a 30 x-height with the band
   off-centre.

## Anatomy (flat front view)

- Hinge cap: rounded bar, overhangs the panel top by 4 units per side.
- Panel: slight kick wider at the bottom; poster face cut out (evenodd).
- Crossbar/brace: the 6-unit rail band between the face and the leg gap — the
  bar that connects the legs, visible as a solid band above the gap.
- Leg gap: trapezoid notch between the legs (8 wide at top, 20 at the feet).
- Feet: kicked pads, overhanging the leg ends by 2 units per side.
- Ground line: inset 4 units per side so the feet overhang it (contact, not pedestal).

## Favicon cut

Chunkier rails, thicker cap, one chalk stroke instead of the list, no ground line
(it dies below 1 px and only muddies the silhouette). Used at 16/32 px.

## Wordmark

Permanent Marker by Font Diner, Inc., outlined to plain SVG paths (no font
reliance at render time). The bundled file's licence is Apache 2.0; the current
Google Fonts release of the same face is SIL OFL 1.1 — free for personal and
commercial use either way. The face's lowercase `i` is dotless, so the dot is
hand-drawn as a tilted square, echoing the date block on the board: that is the
custom letterform detail.

## Colour

Black/white is the primary version. Colour version: riso pink `#E8397F`, chosen
to stay clear of the orange/red/teal inks already used by sibling variants.
Reads on both white and solid black.

## Test log

Rendered with cairosvg at 16/32/64/256 px on white and on `#111111`, Gaussian
squint blur + threshold at 256, circle-mask crop (mark padded inside the circle,
as avatars render it), and 12× nearest-neighbour zoom of the 16 px favicon cut.