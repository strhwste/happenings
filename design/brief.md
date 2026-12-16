# Happenings — Identity Design Brief (shared by all variant agents)

## Product
**Happenings** — self-hosted, federated event discovery. It collects gigs, gigs-in-stories,
exhibitions and local cultural events from venue sites, iCal feeds, ticket shops and the
Fediverse; personalizes them (listening history, calendar replies); optionally shares them
across a federated network. One Docker container, one SQLite file, AGPL.

Audience: music fans, gig-goers, DIY/promoter culture, cultural institutions, self-hosters.
Core objects in the UI: event cards, date+time blocks, door times, artist links, venue maps,
iCal invites with yes/no/maybe, feeds, provenance notes.

## Personality
Should feel: **alive, local-scene, poster/gig-flier energy, playful, honest, handmade-DIY-culture, warm.**
Should NOT feel: corporate SaaS, startup-purple, glossy tech, stock-photo, sterile, corporate Memphis shapes.

## Audience of the mark
- Web UI header + favicon (16 px!) + iCal feed metadata + README header + Docker readme banner.
- Must work as a browser favicon at 16 px and as a big poster.

## Hard rules (checked by orchestrator)
- **Black & white first**: solid fills only. No gradients, no gradients, no drop shadows, no glow.
- Vector only: hand-written SVG, clean paths, few anchor points.
- Survives **16 px** and a **round avatar crop**.
- **No AI-logo tropes**: no gradient blobs, no rounded-squircle-with-glyph, no sparkles ✦,
  no swoosh/orbit atoms, no purple/indigo palettes, no cream+terracotta, no "startup" geometry.
- No section numbers, no blinking/pulsing elements, no blink animations anywhere in previews.
- Wordmarks: prefer letters drawn as custom paths (unique letterforms). If you must use a
  font, state it in NOTES.md and pick a distinctive free one; do NOT rely on system fonts alone.
- Colors: one main color + at most one support color for the color version only. The black-and-
  white version is the real logo.

## Deliverables (in your own variant directory ONLY)
```
design/logo-variants/<your-variant>/
  mark.svg          # symbol/symbol-only, viewBox square-ish, single fill color via currentColor
  lockup.svg        # symbol + wordmark "happenings" horizontal lockup (or stacked if that's your concept)
  wordmark.svg      # wordmark only
  favicon.svg       # symbol optimized for 16–32 px
  preview.html      # presentation sheet (plain semantic HTML + inline CSS, no frameworks, no JS animations)
  NOTES.md          # concept name, one-sentence idea, construction notes, palette hexes, font notes
```

`preview.html` MUST contain these sections (static, no JS, no blinking):
1. Black mark on white, big (256 px) + one-line concept name.
2. White mark on black (solid black panel).
3. Size test row: 16 / 32 / 32 / 64 px at real size on white and on a dark ground.
4. Color version(s) on white and dark grounds, with hex codes printed as text.
5. Round avatar crop test (circle mask via CSS).
6. The full lockup at header size (~40 px tall).
7. A fake 16px favicon tab mock (small browser-tab rectangle).
Sheet style: plain, accessible, neutral gray sheet background (#f5f0eb or similar neutral),
labels in a neutral sans (system-ui is fine for the sheet chrome — sheet chrome is not the logo).
No scroll-jacking, no external network resources (no Google Fonts links; everything local/system).

## Naming
Give your concept a short, evocative English name (1–2 words) and describe the mark in NOTES.md.
The product name stays "happenings" (lowercase) unless your concept argues for a typographic twist.