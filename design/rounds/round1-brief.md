# Round 1 brief — "Paper" (website, issue #55)

Build ONE static page: `design/rounds/round1/index.html` (+ `style.css` if needed). Plain semantic
HTML + CSS, no frameworks, no JS animation loops, no external network resources (fonts: use the
system stack unless the winner's wordmark SVG is embedded inline).

## Identity inputs
- Winner mark/lockup: SVGs from `design/logo-variants/<winner>/` (inline them in the header).
- Tokens: `design/tokens/tokens.json` — use ONLY these values (paper/ink/accent/chalk/mute,
  Atkinson Hyperlegible stack, 8px unit, plate/chalk radii, motion durations).
- Principles: `DESIGN.md` §3 and §7. Hard rules: solid fills not outlines, no numbered sections,
  no pulsing/blinking dots, no spinners, no gradients, one idea per surface, provenance visible
  in mono on every event card.

## Layout logic (distinct from later rounds)
- Single-column feed on chalk ground; day blocks separated by poster bands (tone strips).
- Section heads sit under a hinge-cap rule (the A-board apex motif as a horizontal bar with a
  centered cap block).
- Two chalk marks (bold dash + dot) are the only decorative accents: list bullets, active states.
- Header: wordmark + mark at 40 px; nav as plain text links, active = accent chalk dash.
- Hero: an A-board mock (CSS shapes, solid fills) showing "this weekend" as three chalk lines.
- Event cards: plate radius 6, paper on chalk, meta line in mono (date · door time · venue),
  provenance line ("from: venue iCal · observed …") in mute mono 13px.
- One CTA per view max (accent).

## Content (fake but plausible)
Six events: two gigs, one exhibition, one club night, one talk, one festival day. Include one
"maybe" reply state (accent-deep? no — maybe = accent chalk tilde mark), one past event muted.

## Deliverables
- `design/rounds/round1/index.html`, `style.css`
- Orchestrator screenshots to `design/issue-55/round-1/` (light + 360px width + dark-emulated)
- No web servers left running.