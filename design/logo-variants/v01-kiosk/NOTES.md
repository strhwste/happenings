# V01 — "Kiosk"

**Concept name:** Kiosk

**One-sentence idea:** The word *happenings* is the mark — a warm, poster-slab wordmark that reads like a hand-billed gig flier tacked to a kiosk wall, with a stacked `hap / pen / ings` block for poster use.

## Typeface

- **Alfa Slab One** (SIL Open Font License, by TypeTogether). It is a heavy vintage print/poster slab with real lowercase — honest, printed, gig-flier energy without the coldness of a condensed grotesque or the softness of a rounded startup face.
- The SVGs do **not** depend on the font: every letter is outlined to clean `<path>` data (fontTools, TrueType → SVG path), so the wordmark renders identically everywhere with `fill="currentColor"`.
- Source of the font used for outlining: the font is distributed on DaFont and Google Fonts; the working TTF was taken from the google/fonts repository (`ofl/alfaslabone`).

## Construction

- **wordmark.svg** — `happenings`, lowercase, outlined, tight tracking. Solid fill only.
- **mark.svg / favicon.svg** — monogram fallback: the outlined `h` centred in a square. The heavy slab keeps its mass at 16 px even when the counter closes; it is the stub used when the full word can't fit.
- **lockup.svg** — horizontal lockup: `h` monogram + wordmark, baseline-aligned, for headers (~40 px tall).
- **Stacked gig block** — `hap / pen / ings` broken across three lines (shown in `preview.html`), the poster/kiosk expression. Lines are centred with generous leading so descenders never collide.

## Palette

- Black & white is the real logo (`currentColor` only; no gradients, no shadows).
- One warm gig-flier ink for the colour version: **#FF4F00** (safety / flyer orange).
- Supporting neutrals: ink **#141210**, paper **#FFFFFF**.

## Notes on the brief's hard rules

- Solid fills only; vector paths; survives 16 px and a round avatar crop (the monogram).
- No AI-logo tropes: no gradient blob, no squircle-with-glyph, no sparkle, no swoosh, no purple/indigo, no cream+terracotta.
- The single warm accent is used only in the colour version.