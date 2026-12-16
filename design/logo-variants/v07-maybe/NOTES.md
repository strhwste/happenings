# v07-maybe — “Ripple”

**Route:** Maybe — the RSVP marks (yes-check / maybe-tilde) fused into ONE chunky symbol.
**Concept name:** Ripple.
**Idea:** A chunky yes-check settles onto a maybe-wave — the RSVP tilde becomes water:
an honest “yes, or maybe — it lands either way,” and the ripple carries outward through
the federated network.

## What was kept / replaced

**Replaced** the mark from the cancelled run. The old `mark.svg` was four disconnected
gestures: two diagonal capsules (check arms that never met), a half-donut “bowl”, and a
hook. Raster analysis showed it fragmenting at 16 px into scattered diagonal blobs joined
by thin bridges, and its “tilde” read as a bowl/smile, not a wave. It failed the squint
test (no single fused symbol).

**New mark:** one continuous idea — a check whose vertex melts into a maybe-tilde wave.
Everything else (favicon, lockup, wordmark) was built around it.

## Construction

- Grid: `viewBox="0 0 64 64"`. Monoline strokes, `stroke="currentColor"`, round caps/joins,
  solid color only (no gradients/shadows). Stroke width 11.
- **Check:** `M 19 14.5 L 30 35.5 L 50 14` — short arm ≈ 62° from horizontal, long arm
  ≈ 47°, vertex angle ≈ 71° (classic check proportions).
- **Wave (maybe-tilde):** `M 14 43.5 C 21.6 36.2 24.4 36.2 32 43.5 C 39.6 50.8 42.4 50.8 50 43.5`
  — one full sine period (amplitude 5.5, width 36) drawn as two cubic Béziers (7 anchors).
- **Fusion:** the check vertex (30, 35.5) lands exactly on the wave’s surface at that x
  (wave top edge ≈ 36.1): the V dissolves into the wave, arms merge — one connected
  silhouette, sketchable in one gesture.
- **Circle fit:** all stroke extremes stay inside radius ≈ 30.9 of the box center, so a round
  avatar crop never clips the tip or the wave (verified: max radius 119/128 px at 256 px).
- Total anchors: 3 (check) + 2 cubic segments (wave). Very few.

## Wordmark

- **Fully hand-drawn** lowercase monoline “happenings” — **no font used**, so no license
  applies (the brief prefers custom letterforms; this satisfies that outright).
- Grid: x-height 42 (y 44–86), ascender top y 6, descender bottom y 118, stroke 12,
  round caps. Single-story `a`/`g` bowls are pure circles (r 16) that overshoot the
  x-height by 1 unit (optical correction).
- **Hand-drawn custom details:**
  1. the `i` dot is a tilted dash-dot (`M x+4 27 L x+8 25`), not a round dot;
  2. the `g` tail curls into a mini-tilde wave that echoes the mark.
- The `e` aperture is opened by terminal placement (3-unit gap at stroke 12 — modest,
  matching the bold monoline weight).

## Lockup

- Horizontal: mark left, wordmark right. Mark scaled 1.2× → ink height 55.8 ≈ 1.33× x-height;
  scaled stroke 13.2 vs wordmark 12 — the symbol is deliberately slightly chunkier than the
  wordmark (hierarchy, not mismatch).
- Mark ink center aligned to the wordmark x-height center (y 65). Gap: 26 units.
- `lockup.svg` viewBox: `-6 -6 547.4 136`.

## Favicon

- Same geometry as the mark, stroke thickened to 12.5 (ink 33% at 16 px vs 29% for the mark),
  scale 1.0 — so it stays **round-crop safe** (max radius 125/128 at 256 px) while reading
  bold in a browser tab. Browser-tab slots are square/squircle; circular avatars should use
  `mark.svg`.

## Palette

| Role | Hex | Notes |
| --- | --- | --- |
| Base | `#000000` / `#FFFFFF` | The real logo. Solid `currentColor`, 21:1. |
| Ink (one unexpected color) | `#FF4D00` | Riso-style ink orange. 3.33:1 on white, 6.31:1 on black (passes 3:1 for large marks). Not purple/indigo/cream-terracotta. |

Color versions: mark in ink orange; lockup = orange mark + black wordmark (on white),
orange mark + white wordmark (on black). One main (black) + one support (orange), color
versions only.

## Tests run (all via cairosvg rasterization)

- 16 / 32 / 64 / 256 px on white **and** black: ink coverage identical on both grounds
  (mark 29%, favicon 33%, wordmark 25%, lockup 23%) — clean inversion.
- 16 px connected-component analysis: mark and favicon each resolve to **one** component
  (squint = one symbol, not scattered strokes).
- Round avatar crop: mark OK, favicon OK — no clipping.
- Squint test (32 px, Gaussian blur, 4× upscale): reads as check + wave.
- `preview.html`: static sheet, no JS, no animation, no blinking, no external resources;
  all 21 inline SVGs are well-formed XML; the seven required brief sections are present.
  (This replaced the leftover `preview.html` from the cancelled run.)

## Minimum sizes

- Mark / favicon: 16 px.
- Lockup: ~40 px tall (header use).
- Wordmark alone: ~28 px tall (below that, 12-unit strokes start to merge).