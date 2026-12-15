# 9. Learning from answers with local embeddings plus explainable features

- Status: accepted
- Date: 2026-12-15

## Context

Suggestions should improve from calendar answers, but users must understand why something is suggested. Data should stay local.

## Decision

Scoring combines explainable features (artist affinity, genre, followed venue, distance, friends, past answers) with embedding similarity between new events and accepted ones. Embeddings are computed by a local model (via Melli, Ollama or another configured provider) and stored in sqlite-vec.

## Consequences

Personal data never leaves the instance for learning. The home page can show the main reasons behind each suggestion.
