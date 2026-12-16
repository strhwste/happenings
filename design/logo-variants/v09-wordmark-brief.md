# v09 Säule — wordmark redraw brief

The v09 mark passed its squint test (slender tube, flush cap slab, two thin poster bands, stepped
rip). The Pacifico cursive wordmark fights the brutal column geometry. Owner approved a redraw.
Target dir: /home/severin/Dokumente/github/happenings/design/logo-variants/v09-saeule/

## Requirements
1. New `wordmark.svg`: hand-drawn GEOMETRIC lowercase "happenings" — straight strokes, no cursive
   curves, no swashes. Stroke weight in the same family as the column's poster bands (bands are
   6/64 of tube height on the 64 grid; match that weight ratio against x-height).
2. ONE custom detail echoing the mark: e.g. the "i" dot as the stepped-rip shape, or one letter
   (the "g" or "s") with a torn/stepped edge. Not two details.
3. Rebuild `lockup.svg` around the new wordmark: mark + wordmark, gap = wordmark x-height cap,
   optical centre aligned.
4. Update `preview.html` (static per design/brief.md: no animation, no blinking, no decorative
   numbers, no external resources) with the new wordmark/lockup.
5. Append a "wordmark redraw" section to `NOTES.md`: what clashed, what changed, why, tests run.
6. Raster-test lockup at 256/64/32/16 on white AND black (headless chrome or cairosvg in
   /tmp/opencode) before declaring done. If it fails at 16px, simplify letterforms (fewer curves,
   heavier stems) rather than shrinking detail.

Deliverables: wordmark.svg, lockup.svg, preview.html, NOTES.md (append). mark.svg/favicon.svg
untouched unless a test forces a tweak (then document it). Work only inside v09-saeule/.
No web servers.