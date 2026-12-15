# Happenings

**Self-hosted, federated event discovery.** Happenings collects events from venues, artists and organizers, enriches them with plugins, filters them for you personally, and – if you want – shares what it found in an open network, so the same page never has to be scraped a thousand times.

> Status: planning / pre-alpha. Nothing runs yet. See [PLAN.md](PLAN.md) for the roadmap and the open issues for what comes next.

## Why

Event information is scattered across venue websites, Instagram (often only in Stories), ticket shops and closed platforms like Bandsintown, Songkick or Resident Advisor. Few venues offer an iCal feed. Open community calendars such as Gancio and Mobilizon exist, but someone has to type every event in by hand.

Happenings closes that gap:

- **Collect** – from iCal feeds, schema.org data on websites, Fediverse calendars, ticket APIs, declarative scraping recipes, LLM extraction and AI agents such as Hermes.
- **Understand** – match duplicates, link artists to MusicBrainz and venues to OpenStreetMap/Wikidata, tag genres.
- **Enrich** – plugins add annotations, e.g. an SDG check for talks and exhibitions.
- **Personalize** – your listening history (ListenBrainz, Last.fm, Spotify, Apple Music) and your calendar answers decide what you see.
- **Deliver** – a home page ("next weekend", "an artist you listen to a lot plays in three weeks"), iCal feeds per venue, artist and tag, and invitations straight into Gmail, Outlook or any CalDAV calendar with yes / no / maybe.
- **Share** – optionally, in a federated network of instances with open index nodes. Every event is captured once and reused by everyone.

## Principles

- **Self-hosted first.** One Docker container, one SQLite file, configuration in `.env` and TOML. No accounts needed for a personal instance.
- **Plugins over core features.** Sources, enrichment, UI panels and outputs are plugins, much like Home Assistant integrations.
- **No code over the network.** Shared scraping recipes are declarative (feed URL, JSON-LD mapping, CSS selectors). Executable code is only ever installed locally.
- **Provenance everywhere.** Every fact knows where it came from, so errors are traceable and sharing is controllable.
- **Annotate, never overwrite.** Plugins add annotations; core event data stays clean.
- **Use standards.** schema.org for the data model, iCalendar/iMIP for calendars, and the AT Protocol or ActivityPub for the network (decided in phase 4).
- **Respect people and rights.** Facts are shared, flyers and private data are not. School and other circle events never reach the public index.

## Documentation

| File | Content |
| --- | --- |
| [PLAN.md](PLAN.md) | Phases, gates and milestones |
| [AGENTS.md](AGENTS.md) | Instructions for AI coding agents working on this repo |
| [docs/architecture.md](docs/architecture.md) | Components, data model, plugin system, network model |
| [docs/research.md](docs/research.md) | Existing projects, data sources, APIs and legal notes |
| [docs/adr/](docs/adr/) | Architecture decision records |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to contribute |
| [SECURITY.md](SECURITY.md) | Security model and reporting |

## Building

```sh
cargo build
cargo test
```

Requires a recent stable Rust toolchain. Docker setup follows in milestone 1.

## License

[AGPL-3.0-or-later](LICENSE). If you run a modified Happenings as a network service, you share your changes.
