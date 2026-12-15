# 7. Provenance for every fact, annotations instead of overwrites

- Status: accepted
- Date: 2026-12-15

## Context

Events come from many sources of varying quality, and plugins add their own data. Errors must be traceable and plugin output must not corrupt core data.

## Decision

- Every event is backed by one or more observations (channel, time, raw hash, extractor, model, confidence).
- Only the matching stage writes `event` rows; sources and agents deliver candidates.
- Enrichment plugins write annotations in their own namespace, modeled on the W3C Web Annotation Data Model (target, body, provenance). They never change core fields.

## Consequences

Every suggestion can be explained and every error traced to its source. Other instances can subscribe to annotation namespaces selectively.
