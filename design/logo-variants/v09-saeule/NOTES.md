# Happenings — v09 “Säule” · Poster Column

**Concept:** the Litfaßsäule — the Berlin advertising column (Josephsstütze). The first “website”
of every venue: a slender street column papered with event posters.

**One sentence:** a tall slender cylinder under a flush cap slab, wrapped in two poster bands,
one of them torn at the edge.

## Mark (final geometry, 64 × 64)

- **Tube:** x 22–42 (20 wide), y 8–56 (48 tall) → 1 : 2.4, straight sides, flat bottom,
  no pedestal.
- **Cap:** flat slab y 4–8 (4 units ≈ 7.7 % of total height), x 18–46 (4 units overhang each
  side), **flush on the tube — zero gap**, part of the same silhouette path (one `<path>`,
  `fill-rule="evenodd"`), so no lid seam can appear.
- **Poster bands:** exactly two negative-space strips, 6 units each (12.5 % of tube height):
  band 1 y 16–22, band 2 y 30–36, separated by 8 units of solid tube. Straight edges.
- **The one torn detail:** band 2’s right edge is a 2-step rip (x 42 → 38 → 41) — the poster’s
  wrapped edge, torn. Clear at 64 px and above; at 16 px it smooths into a slightly shorter
  band without noise.
- `favicon.svg`: same silhouette, bands 7 units (14.6 %), rip simplified to a single step.

## Rework history

- **v1 — chess pawn / thread spool.** Cause: flared pedestal + waisted silhouette + curved seams.
  Fix: pedestal deleted, bands straightened.
- **v2 — locker / drawer unit / vending machine.** Cause: stubby tube (24 × 47), cap floating
  with a gap (read as a lid), bands too wide (7–9 units) reading as drawer fronts. Fix: this round.
- **v3 (final) — per fixed constraints:** tube 20 × 48 (1 : 2.4); cap flush, thin, 4-unit
  overhang, single path (zero gap); two thin straight bands with one stepped rip.
- **Tests (headless Chrome, raster, /tmp/opencode):** 16 / 32 / 64 / 256 px on white and on
  #111; 3 px blur “squint” at 256 px on both grounds; round-avatar crop 32/40/64 px; favicon
  16/32 px. The blurred mark reads as a tall column with two poster bands — no locker grid,
  no drawer stack, no vending side panels, no furniture base.
- **Honest verdict:** after three rounds the furniture read is gone; the mark is kept. The
  remaining compromise is the long bare tube below band 2 (the column’s plinth zone), which
  also anchors the silhouette. If a future round still reads as furniture, cutting the route
  is acceptable — but on my raster tests it does not.

## Palette

| Role | Hex | Use |
| --- | --- | --- |
| Ink | `#111111` | black version — the real logo |
| Paper | `#FFFFFF` | reversed version |
| Main | `#E4572E` | vermillion poster ink, colour mark |
| Support | `#177E6E` | teal, flake dot of the wordmark only |

No gradients, no purple/indigo, no cream + terracotta. Black & white is the primary identity.

## Typography

- Wordmark: lowercase **happenings** set in **Pacifico** (SIL Open Font License 1.1), downloaded
  from DaFont (https://www.dafont.com/pacifico.font) and outlined to raw SVG paths — no font
  dependency at render time. Unchanged across rework rounds; it still works.
- Custom letter: the **“i”** is hand-drawn (font glyph replaced): a waivered brush stem plus an
  irregular torn-paper flake as the dot, echoing the mark’s torn band edge. All other letters
  are outlined Pacifico glyphs.

## Files

- `mark.svg` — symbol only, viewBox 0 0 64 64, single `fill="currentColor"` path.
- `lockup.svg` — horizontal mark + wordmark (viewBox 0 0 207.8 60), rebuilt on the final mark.
- `wordmark.svg` — wordmark only, tight viewBox.
- `favicon.svg` — small-size variant (thicker bands, single-step rip).
- `preview.html` — static sheet: black on white, white on black, 16/32/32/64 size tests on white
  and dark, colour versions with hex codes, round-avatar crop, 40 px lockup, 16 px tab mock.
  No JavaScript, no animation, no external resources.
- `NOTES.md` — this file.
