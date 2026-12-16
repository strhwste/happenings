# V10 — “Sidewalk”

The A-frame sandwich board: the foldable sign cafés and venues kick out onto the pavement.
It says *we are open, come in, here is what’s on tonight* — which is exactly what Happenings is.

## Idea

A chunky A-frame sign seen straight on: solid black silhouette, hinge cap across the apex,
the poster face cut out as negative space with two bold chalk marks on it, and a kicked-out
notch between the legs so the A reads even at favicon size.

## Construction notes

- Grid: 64 × 64, single path, `fill="currentColor"`, solid fills only, no gradients.
- **Hinge cap** (the one custom detail): a rounded bar across the apex, overlapping the top of
  the frame so cap + silhouette fuse into one mass. It is what separates the mark from a
  generic tent or a letter A — a tent has no ridge bar, a letter A has no poster.
- **Poster face**: trapezoid hole between the legs (winding reversed so it stays open under
  `nonzero` fill). Its sides run parallel to the frame sides, keeping the rail width constant.
- **Chalk marks**: two solid bars inside the poster (long line + short line = “what’s on, then
  when”). Never actual text.
- **Leg kick**: an inverted-V notch at the bottom centre opens the space between the feet, so the
  silhouette reads as two legs standing on the pavement rather than a solid slab.
- `favicon.svg` drops the second chalk mark and thickens the first: at 16 px the poster is one
  blob anyway, and one heavy dash survives the downsampling.
- Verified at 256 / 64 / 32 / 16 px on white and black, nearest-neighbour zoom at 16 px, and a
  round-crop test. The silhouette stays centred in a circle mask.

## Palette

- Primary: black `#111111` on white `#ffffff` (the real logo).
- Reversed: white on `#111111`.
- Colour version: one ink, “open-sign red” `#E03E36` (riso-red / café OPEN-sign energy).
  At most this one support colour; never purple, indigo, or cream + terracotta.
- Sheet background for previews: neutral `#f5f0eb`.

## Wordmark / font notes

- Face: **123Marker** by Olivier Mordefroid, taken from dafont.com (dafont license category:
  *100% free* — free for personal and commercial use). Chunky marker lowercase matches the
  poster/flier energy of the mark.
- The letters are outlined to plain SVG path data in `wordmark.svg` and `lockup.svg`; the font
  file itself is not modified, embedded or redistributed — the deliverables contain finished
  vector graphics only.
- Custom letter: the **“i”** is hand-drawn as a path (marker stem with rounded caps plus a
  tilted square chalk dot), replacing the font glyph. The rest of the wordmark is the outlined
  face at its native spacing, flipped to SVG y-down coordinates.
- Wordmark viewBox is in font units (1000 upm); the lockup scales it to a 30-unit x-height and
  centres the x-band on the mark’s optical centre (y ≈ 30.5 of 64).

## Files

- `mark.svg` — symbol only, 64 × 64, `currentColor`.
- `favicon.svg` — 16 px-optimised symbol (single chalk mark).
- `wordmark.svg` — “happenings” only.
- `lockup.svg` — mark + wordmark, horizontal, 390 × 64.
- `preview.html` — static sheet: big mark, reversed, size row, colour, round crop, header lockup,
  fake favicon tab. No JS, no animation, no external resources.