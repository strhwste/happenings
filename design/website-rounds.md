# Website design rounds — sequential plan (issue #55)

One subagent per round, **two at a time max**, each round built on the winner's identity and
visually **distinct from the previous round** (different layout logic, not just a theme swap).
After every round: Playwright screenshot → orchestrator critique → the next round's brief names
what changes and why. Static HTML + CSS only, semantic, no framework, no JS animation loops.

## Round 1 — "Paper" (print logic, light)
Chalk ground `#F5F0EB`, ink plates, poster bands as day separators. Single-column feed;
hinge-cap rules under section heads; two chalk marks as bullets/anchors. Header = wordmark +
A-board mark at 40 px. Hero: an A-board mock with this weekend's lineup as chalk text.
Distinct from: everything else — it is the print sheet.

## Round 2 — "Night Ink" (inverted tone, dashboard logic)
Same tokens inverted: ink ground, chalk text, accent red for active states. Layout logic changes
to **day columns** (week grid) with mono metadata rails; provenance lines visible per card.
Distinct from Round 1 by layout logic (columns vs single column) and tone.

## Round 3 — "Wall" (density logic)
Dense event wall: grid of plates, bulb-row static separators between bands, tear motif on
dismiss affordances. Filters as chalk chips. Distinct from Round 2 by density and separator motif.

## Round 4 — "Poster" (expressive, optional vgpu)
Oversized display type, poster-wall hero. Optional WebGPU ink-wash background (static noise
texture, slow drift ≤ ambient, respects prefers-reduced-motion; no blinking, no loops of dots).
Distinct from all: type-led, not data-led.

## Rules per round
- No outlines-only cards, no numbered sections, no pulsing dots, no spinners, no gradients.
- Tokens only from `design/tokens/tokens.json`; missing token → add to the JSON, not to CSS.
- Screenshots committed under `design/issue-55/round-N/` and posted to issue #55.