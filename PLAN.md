# Plan

Happenings is built in five phases. Every phase ends at a **gate**: if the gate is not met, the phase is improved before the next one starts. Each phase is a GitHub milestone, with one tracking issue and one sub-issue per task.

Estimates assume one person working alongside a day job, with AI help for coding.

All tasks are listed in [docs/roadmap/issues.tsv](docs/roadmap/issues.tsv). `scripts/bootstrap-github.sh` turns them into labels, milestones, tracking issues and sub-issues on GitHub (needs the GitHub CLI).

| Phase | Effort | Goal | Gate |
| --- | --- | --- | --- |
| 1 · MVP | 4–8 weekends | A personal instance that reads iCal and JSON-LD sources, exports iCal and sends calendar invitations | Runs stable for 4 weeks with your 10 key venues |
| 2 · Agent | 4–6 weekends | Agents and LLMs can deliver events; duplicates are merged; first enrichment plugins | Spot checks show hardly any duplicates in the feed |
| 3 · Personal | 4–8 weekends | Music taste, explainable scoring, embeddings, learning from calendar answers, UI plugins | More accepts than declines on invitations |
| 4 · Network | 2–4 months | Protocol decision, index nodes, recipe registry, circles, friends, Fediverse bridge | A second instance syncs in both directions |
| 5 · Instagram | ongoing, optional | Opt-in channel plugin in its own repository | – |

## Phase 1 · MVP

- Data model and SQLite migrations, including genres
- Plugin API: traits and manifest format
- Extractors for iCal and JSON-LD (schema.org `Event`)
- Venues configured in TOML, with a test run
- Scheduler with an interval per channel
- iCal export per venue, artist and tag
- Invitations via iMIP to Gmail and Outlook, replies via IMAP
- Minimal web UI: home page with "next weekend"
- Radius filter by distance
- docker-compose for one instance
- Dogfooding: 10 venues for 4 weeks

## Phase 2 · Agent

- HTTP API `submit_candidates` for external agents
- MCP server: search events, follow venues, submit candidates, answer invitations
- LLM extractor via `genai` with roles (extraction, vision, matching); Ollama, Melli and any OpenAI-compatible endpoint
- Declarative recipe format, recipe extractor, test pages
- Agent-assisted recipe creation
- Matching stage 1 (blocking in code) and stage 2 (LLM for unclear pairs), decision log
- Enrichment plugin interface and annotation storage
- LLM cost brake: raw-hash cache, local before cloud, weekly budget

## Phase 3 · Personal

- Music plugins: ListenBrainz, Last.fm, Spotify, later Apple Music
- Entity resolution: MusicBrainz IDs for artists, OSM/Wikidata for venues
- Genre tree with inheritance rule
- Explainable scoring
- Local embeddings in sqlite-vec
- Learning from calendar answers
- Artist alert within travel radius, presale alert
- Exhibitions with running times
- UI plugin system (sidebar panels, home cards) with an SDG profile example
- SDG-check enrichment plugin as reference

## Phase 4 · Network

- Protocol prototype: AT Protocol versus ActivityPub, decision ADR
- Record types: observation, annotation, recipe (proposed to Lexicon Community or as an FEP)
- Index node with PostgreSQL and PostGIS
- Recipe registry: versions, health, orphaned sources
- Trust: follow and mute instances, namespace subscriptions
- Visibility levels and circles
- Friends and RSVP sharing
- Fediverse bridge
- Venue suggestions

## Phase 5 · Instagram

- Separate repository `happenings-instagram`
- Public posts, logged out, with vision extraction
- Stories as explicit opt-in with a secondary account and clear warnings

## Not yet planned

- `DESIGN.md`: visual design and UI principles – to be worked out next.
