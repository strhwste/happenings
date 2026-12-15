# 6. Shared recipes are declarative only

- Status: accepted
- Date: 2026-12-15

## Context

Instances share how to read a source, so not every instance develops its own scraper. Sharing executable code (for example Python) would let anyone run code on every instance that enables the recipe.

## Decision

Shared recipes contain only declarative data: feed URL, JSON-LD mapping, CSS selectors, field mappings, a saved test page and the expected result. Recipes are versioned. Pages that need real code are handled by a locally installed plugin or by an agent; such code is never fetched from the network automatically.

## Consequences

The network cannot be used to distribute malware through recipes. Some hard pages need an agent or a local plugin.
