# Contributing

Thanks for your interest in Happenings! The project is in its planning phase, so the most valuable contributions right now are feedback on the plan, venue recipes and small, focused pull requests for open issues.

## Before you start

- Read [README.md](README.md), [PLAN.md](PLAN.md) and the [ADRs](docs/adr/).
- Pick an issue from the current phase, or open one to discuss your idea first.
- AI-assisted contributions are welcome. Please follow [AGENTS.md](AGENTS.md) and review the output yourself before opening a pull request.

## Pull requests

1. One issue, one pull request. Link the issue (`Closes #12`).
2. Run `cargo fmt --all`, `cargo clippy --workspace --all-targets -- -D warnings` and `cargo test --workspace`.
3. Add tests and fixtures for new extractors (a saved page or feed and the expected result).
4. Describe what you changed and why, and anything you are unsure about.

## Recipes

Recipes for reading venue websites live in [`recipes/`](recipes/). They are declarative only (no code) and must include a saved test page and the expected events. See [recipes/README.md](recipes/README.md).

## Decisions

Larger changes to architecture, data model or protocol need an ADR in `docs/adr/`. Open a pull request with the ADR first; code follows once it is accepted.

## License

By contributing you agree that your contribution is licensed under AGPL-3.0-or-later.
