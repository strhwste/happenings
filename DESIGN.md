# DESIGN.md — Happenings design language

Status: **draft for owner decision.** Identity route "Sidewalk" (v10) is the orchestrator's
recommendation; the language below is written for it and carries swap notes for the runner-up.
Nothing here is final until the winner is picked.

## 1. The idea in one sentence

**Happenings is the sidewalk sign, federated:** a venue puts a board out and says *here is what's
on tonight* — Happenings does that for everyone, once, and shares it.

## 2. Identity

- **Concept name: Sidewalk.** The A-board / sandwich board: two panels in an A, hinge cap at the
  apex, poster face with two chalk marks. One object that means "come in, something's on".
- **Wordmark:** lowercase `happenings`, free 123Marker letterforms outlined to paths, with the
  hand-drawn "i" (rounded marker stem + tilted square chalk dot) as the one custom letter.
- **Ink:** riso pink `#F0388B` on paper white / ink black (owner decision). Black & white is the
  real logo; the pink is the print ink, never a decoration.
- **Swap note:** if **Marquee** (v05) wins, the language keeps its structure but the motif becomes
  the static bulb row ("Bulb Row") and the wordmark becomes the custom stroke set.

## 3. Principles (anti-AI-design rules, enforced)

1. **Solid shapes, not outlines.** Cards and panels are filled surfaces separated by space and
   tone, never 1 px outline boxes. Outlines may appear only as *drawn* marks (chalk lines, tears).
2. **No numbered sections.** Hierarchy comes from type scale and position, never "01 / 02 / 03".
3. **No blinking, no pulsing, no spinner dots.** Dots exist as *static* chalk/print marks. Motion
   is feedback on action only (press, reveal, draw-once), never ambient loops.
4. **No gradients, no glow, no glass.** Print logic: ink on paper. Depth is overlap and tone.
5. **One idea per surface.** If a screen needs three ideas, it is three screens.
6. **Provenance is visible.** Every event card shows where it came from, in mono, quietly.
7. **Reduced motion respected.** Everything appears instantly or cross-fades ≤120 ms.

## 4. Tokens (design-tokens.org format, see `design/tokens/tokens.json`)

| Token | Value | Use |
| --- | --- | --- |
| `color.paper` | `#FFFFFF` | page surface |
| `color.ink` | `#111111` | text, primary shapes |
| `color.accent` | `#F0388B` | riso pink: links, active marks, one CTA per view (owner decision) |
| `color.accent-deep` | `#8A1210` | reserved: errors/crisis only, never brand |
| `color.chalk` | `#F5F0EB` | secondary surface, sheet background |
| `color.mute` | `#6E675f` | metadata, secondary text |
| `font.text` | Atkinson Hyperlegible (OFL, self-hosted) | body, headings |
| `font.meta` | Atkinson Hyperlegible Mono (OFL) | dates, times, provenance, hexes |
| `space.unit` | 8 px | all spacing is a multiple |
| `radius.plate` | 6 px | plates and cards (signage, not app-blob) |
| `radius.chalk` | 2 px | small marks, chips |
| `motion.fast` | 120 ms | press feedback |
| `motion.base` | 200 ms | reveal of new content |
| `motion.slow` | 320 ms | screen/section change |
| `motion.draw` | 800 ms | chalk line draws itself once on load |

## 5. Motif grammar

- **Chalk marks:** the two marks inside the poster face are the accent grammar — a bold dash and a
  dot. Used as: active state, list bullets, section anchors. Static.
- **Hinge cap:** the rounded apex bar is the join/divider motif: section heads sit under a hinge-cap
  rule; stacked panels share a cap edge.
- **Poster bands:** horizontal tone bands separate day-blocks in calendars and feeds.
- **Tear:** the zigzag/stepped rip appears once per surface maximum, as the "cut here" affordance
  (dismiss, remove, unsubscribe). Never twice.

## 6. Type scale

| Step | Size / weight | Voice |
| --- | --- | --- |
| Display | 40–64 px, 700 | brand moments, page titles |
| Heading | 24–28 px, 700 | section heads, under a hinge-cap rule |
| Body | 16–17 px, 400 | event descriptions |
| Meta | 13 px mono, 400 | dates, times, provenance, tokens |
| Mark | wordmark only | header, favicon |

## 7. Do-not list

- No purple/indigo, no cream+terracotta, no gradient blobs, no sparkles ✦, no squircle-with-glyph.
- No outline-only cards, no numbered section headers, no pulsing/blinking dots, no spinners.
- No confetti, no success animations, no parallax, no auto-carousels.
- No stock photos of people; flyers are shown as printed objects, never as faces.

## 8. Status of open decisions (2026-12-16, owner)

- **Mark:** the owner draws it themselves. Supporting takes live in `design/logo-variants/`
  (v11-board34 = orchestrator pick, v11-board = flat take); head-to-head sheet in
  `design/issue-55/sidewalk-headtohead.html`. No further subagent logo rounds.
- **Ink:** riso pink `#F0388B` (tokens updated).
- **Website rounds:** ON HOLD until the owner says go.
- v09 Säule wordmark redraw: delivered (geometric slab lowercase, stepped-rip i-dot) — kept on
  the branch as a reference take, superseded by the owner's own mark work.