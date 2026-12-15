# 3. Rust workspace with small crates

- Status: accepted
- Date: 2026-12-15

## Context

The core must be reliable, run on small home servers and stay maintainable as plugins grow.

## Decision

Happenings is written in Rust (stable, edition 2021) as a Cargo workspace. Each concern is its own crate (`core`, `store`, `plugin-api`, one crate per built-in extractor and output, `server`). Async runtime: tokio. Web framework: axum. Database access: sqlx.

## Consequences

Built-in plugins are compiled in behind feature flags. Third-party plugins in other languages run as separate processes over the HTTP plugin interface.
