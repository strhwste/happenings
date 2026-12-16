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
| Support | — | dropped in the wordmark redraw (the redrawn i-dot is ink, not teal) |

No gradients, no purple/indigo, no cream + terracotta. Black & white is the primary identity.

## Typography

- Wordmark: lowercase **happenings**, hand-drawn geometric slab letterforms (raw axis-aligned rect
  paths, no font dependency, no cursive curves, no swashes). Monoline stroke weight 4 units — the
  same slab family as the column’s 6-unit poster bands.
- Custom letter: the **“i”** dot is the mark’s stepped-rip shape (full → in → out), echoing band 2’s
  torn edge. The **“a”** and **“g”** bowls carry an open bottom-right aperture so they read as bowls,
  not closed “o” rings.
- The Pacifico wordmark was removed in the redraw round (see log below).

## Files

- `mark.svg` — symbol only, viewBox 0 0 64 64, single `fill="currentColor"` path.
- `lockup.svg` — horizontal mark + wordmark (viewBox 0 0 240 60), rebuilt on the final mark + redrawn wordmark.
- `wordmark.svg` — wordmark only, tight viewBox 0 0 186 38.
- `favicon.svg` — small-size variant (thicker bands, single-step rip).
- `preview.html` — static sheet: black on white, white on black, 16/32/32/64 size tests on white
  and dark, colour versions (main only), lockup ladder on white and dark, 40 px lockup, round-avatar
  crop, 16 px tab mock. No JavaScript, no animation, no external resources.
- `NOTES.md` — this file.

## Wordmark redraw log (queued round)

- **What clashed:** the Pacifico cursive wordmark fought the column’s brutal geometry — curved
  swashes and organic brush stems against straight-sided slab bands and a flush cap. The two read as
  unrelated systems. Owner approved a redraw; the **mark was kept** (it had passed the squint test).
- **What changed:**
  - New hand-drawn geometric lowercase **happenings**: monoline slab strokes, straight-sided, no
    cursive curves, no swashes, no font dependency (raw rect paths).
  - Stroke weight 4 units, same slab family as the column’s 6-unit poster bands (bands vs strokes
    tested side by side in the lockup).
  - ONE custom detail echoing the mark: the **“i” dot is the stepped-rip shape** (full → in → out),
    mirroring band 2’s torn edge. At 16 px it smooths to a plain dot without noise.
  - **“a”/“g” bowls** get an open bottom-right aperture so they read as bowls, not closed “o” rings
    (the first closed-ring draft read as “hoppennings”).
  - x-height 18 ≈ tube width 20, so mark and wordmark share one proportion; wordmark optically
    centred on the tube; mark-to-wordmark gap = one x-height.
  - Support teal `#177E6E` **dropped**: the redrawn dot is ink (`currentColor`), not teal. Palette is
    now `#111111` / `#FFFFFF` / `#E4572E` only.
- **Why:** one visual language (slab, straight, torn-edge detail) for mark + wordmark, identity kept
  black & white, and small-size resilience.
- **Raster tests (headless Chrome, /tmp/opencode):** lockup 256/64/32/16 on white and on `#111`;
  squint blur at 256 (mark + wordmark read as one system); 40 px header; 16 px tab mock. 32/64/256
  are clean; the squint reads as column + wordmark. At 16 px the wordmark sits at the legibility
  floor and the mark anchors the lockup — letterforms are already curve-free, so no further
  simplification was required. `mark.svg` / `favicon.svg` untouched (no test forced a tweak).
