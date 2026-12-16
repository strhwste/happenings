# v09 Säule — wordmark redraw brief (queued round)

Context: the column mark passed after two reworks (slender tube 1:2.4, flush cap slab, two thin
poster bands, stepped rip). The owner rejected the Pacifico cursive wordmark: it fights the
brutal column geometry. The MARK stays; only the wordmark system is redrawn.

## Task
Work in /home/severin/Dokumente/github/happenings/design/logo-variants/v09-saeule/ (overwrite
wordmark.svg and lockup.svg; keep mark.svg/favicon.svg unless a raster test forces a tweak).

1. Draw "happenings" as hand-drawn geometric lowercase matching the column's language:
   - monoline or slab-stem strokes, straight-sided, no cursive curves, no swashes;
   - stroke weight in the same family as the column's band thickness (test: bands vs strokes);
   - ONE custom detail echoing the mark: e.g. the "i" dot as the stepped-rip shape, or one
     letterform with a torn/stepped edge;
   - x-height proportioned so the lockup's cap sits flush like the column's cap slab.
2. Rebuild lockup.svg: mark + new wordmark, optical centre, gap = x-height cap.
3. preview.html: static sheet per brief (no animation/blinking/numbers); update the colour and
   lockup sections; keep palette (#111111 / #FFFFFF / #E4572E main; support teal only if the
   redrawn dot uses it — otherwise drop the support colour).
4. NOTES.md: append a "wordmark redraw" log: what clashed, what changed, why.

## Tests
Raster 256/64/32/16 lockup on white AND black; squint blur at 256 (mark+wordmark must read as one
system); 40px header size; 16px tab mock. If the new wordmark cannot hold at 16px, simplify
letterforms (fewer curves, heavier stems) rather than shrinking detail.

Deliverables: wordmark.svg, lockup.svg, preview.html, NOTES.md (mark/favicon untouched unless a
test forces a documented tweak). Touch nothing outside v09-saeule/. No web servers.