# AGENTS.md

Instructions for AI coding agents (Claude Code, opencode, Hermes, Codex and others) working on Happenings. Humans are welcome to read it too.

## Read first

1. [README.md](README.md) – what Happenings is and its principles
2. [PLAN.md](PLAN.md) – phases and gates; work on the current phase only
3. [docs/architecture.md](docs/architecture.md) – components, data model, plugin system
4. [docs/adr/](docs/adr/) – decisions already taken; do not silently contradict them

## Workflow

- One issue per change, one pull request per issue. Reference the issue in the PR (`Closes #12`).
- Keep pull requests small and focused. Split when a change touches more than one crate without need.
- If you have to deviate from an ADR, write a new ADR that supersedes it and say so in the PR.
- If an issue is unclear, ask in the issue instead of guessing large design questions.

## Commands

```sh
cargo fmt --all              # format
cargo clippy --workspace --all-targets -- -D warnings
cargo test --workspace
```

All three must pass before a pull request. CI runs the same.

## Code conventions

- Language: English for code, comments, docs, commits and issues.
- Rust stable, edition 2021. No `unsafe` without an ADR.
- Errors: `thiserror` in libraries, `anyhow` only in binaries.
- Async runtime: tokio. Web: axum. Database: sqlx with SQLite (instance) and PostgreSQL (index node, phase 4).
- Field and type names follow schema.org where a schema.org term exists (`startDate`, `doorTime`, `eventStatus` …), mapped to snake_case in Rust.
- Every crate has a crate-level doc comment explaining its purpose in two or three sentences.
- Tests next to the code; fixtures (saved HTML pages, iCal files) under `tests/fixtures/`.

## Architecture rules (do not break)

1. **Provenance:** Every stored fact links to an `observation` (source, time, raw hash, extractor, model). Never store an event without it.
2. **Annotate, never overwrite:** Enrichment plugins write annotations in their own namespace. They never change core event fields.
3. **Only matching writes events:** Sources and agents deliver candidates; the matching stage is the only writer of `event` rows.
4. **No executable code from the network:** Shared recipes are declarative (feed URL, JSON-LD mapping, CSS selectors). Never add a feature that downloads and runs code.
5. **Manifests:** Every plugin declares what it reads, writes and needs. The core enforces the declaration.
6. **Privacy:** Circle and private events never reach an index node. Images (flyers, story screenshots) are deleted after extraction and never shared.
7. **Respect sources:** Honor robots.txt and machine-readable text-and-data-mining reservations. Keep fetch intervals polite (default: once every three days per page).
8. **LLMs are optional:** Everything in phase 1 works without any model. LLM calls go through the `ExtractionModel` trait and the configured provider roles, never a hard-coded vendor.

## Crate map

| Crate | Purpose |
| --- | --- |
| `happenings-core` | Data model (schema.org), matching, scoring |
| `happenings-store` | SQLite storage, migrations, embeddings |
| `happenings-plugin-api` | Traits and manifest types for all plugin kinds |
| `happenings-extract-ical` | iCal/ICS extractor |
| `happenings-extract-jsonld` | schema.org JSON-LD extractor |
| `happenings-extract-recipe` | Declarative CSS recipe extractor |
| `happenings-extract-llm` | LLM extractor via `genai` |
| `happenings-output-ical` | iCal feeds |
| `happenings-output-imip` | Calendar invitations and reply handling |
| `happenings-server` | Binary: API, MCP server, web UI, scheduler |

## Commit messages

Conventional style: `feat(extract-ical): parse RRULE`, `fix(store): …`, `docs: …`, `chore: …`.

## Design

Visual design and UI principles will live in `DESIGN.md` (not written yet). Until then keep the web UI plain and accessible: semantic HTML, no heavy frontend framework.
