# Architecture

One Rust service in Docker: source plugins deliver event candidates, a matching stage merges them with what is stored, and personal scoring, outputs and later the network sit on top. Every candidate keeps its provenance.

```text
 Source plugins ──┐                         ┌── Music plugins (taste)
 External agents ─┼─► Matching ─► Database ─┼─► Scoring ─► Outputs
                  │      ▲                  │              ├─ Home page, iCal feeds
       LLM interface ────┘                  │              ├─ Invitations (iMIP)
                                 Enrichment ┘              └─ Event network (phase 4)
```

## Components

1. **Source plugins** (trait `Source`): ics, jsonld, recipe, llm, instagram. Each returns an `EventCandidate` with source, timestamp and raw-data hash.
2. **External agents:** HTTP/MCP interface `submit_candidates`. Agents (Hermes, opencode …) handle browsers and logins; Happenings validates and stores. This is the project's most important contract.
3. **LLM interface** (trait `ExtractionModel`): text and image extraction against a JSON schema derived from Rust types (`schemars`). Providers via configuration: OpenAI, Anthropic, Ollama or any OpenAI-compatible endpoint (vLLM, Melli). Roles map to models: `extraction`, `vision`, `matching`; `auto` lets a router like Melli decide.
4. **Matching:** stage 1 in code (same day ±1, same or nearby venue, title similarity) forms candidate pairs; stage 2 lets an LLM decide unclear pairs: merge, enrich or new. Every decision is logged.
5. **Entities:** artists get MusicBrainz IDs, venues OSM or Wikidata IDs.
6. **Enrichment:** plugins attach annotations in their own namespace (e.g. `sdg`).
7. **Scoring:** explainable features (artist affinity, genre, followed venue, distance, friends, past answers) plus embedding similarity to your accepted events (local model, stored in sqlite-vec).
8. **Outputs:** home page, iCal feeds, invitations via iMIP, later the event network and a Fediverse bridge.
9. **Configuration:** `.env` plus TOML, no user accounts. A public instance protects settings with an admin token.

## Code or agent

Whatever runs the same way every week is code. Whatever looks different every time is handled by an LLM or an agent.

| Task | Approach |
| --- | --- |
| iCal, invitations, IMAP, JSON-LD, network protocols | Code |
| Matching stage 1, scoring, scheduling | Code |
| Unstructured websites, flyers, story images | LLM via the interface |
| Unclear duplicates, genres of unknown artists | LLM |
| Setting up a new venue, finding a feed, login pages | Agent |

**Recipe instead of a permanent agent:** when a venue is set up, an agent works out once how to read it and stores a declarative recipe. Code runs the recipe on schedule without an LLM. The agent returns only when the recipe breaks.

## Calendar output

Invitations are ordinary iMIP emails (`METHOD:REQUEST`) to your calendar address, so they work with Gmail, Outlook and CalDAV alike. Replies (`REPLY`) arrive at Happenings' mailbox and are read via IMAP. Changes reuse the UID with a higher `SEQUENCE`; cancellations use `METHOD:CANCEL`. Only events above a score threshold become invitations, with a weekly cap; the rest goes to a digest. Accept counts strongly, decline strongly negative, maybe weakly, no answer is no signal.

## Data model

| Table | Key fields |
| --- | --- |
| `venue` | id, name, address, geo, osm_id, wikidata_id |
| `artist` | id, name, mbid, wikidata_id, aliases, links |
| `event` | id, title, schema_type, start, end, venue_id, status, short_description, url, ticket_url, offers, door_time, onsale_start, presale_start, network_id, visibility |
| `event_artist` | event_id, artist_id, role |
| `tag`, `event_tag` | free tags (outdoor, family, free) |
| `genre` | id, name, parent_id, schema_type, musicbrainz_genre |
| `artist_genre` | artist_id, genre_id, weight, source |
| `venue_genre` | venue_id, genre_id, weight |
| `event_genre` | event_id, genre_id, origin (source, artist, venue, llm) |
| `source` / `channel` | id, venue_id, kind, url, extractor, recipe, interval, last_run, tdm_reservation, share |
| `observation` | id, channel_id, event_id, raw_hash, extract_json, extractor, model, confidence, observed_at |
| `annotation` | id, event_id, namespace, body_json, plugin, plugin_version, model, created_at |
| `dedupe_decision` | candidate_a, candidate_b, decision, decided_by, reason |
| `follow` | target_type (venue, artist, tag, area), target_id, priority |
| `taste` | artist_id, score, plugin, period |
| `feedback` | event_id, answer, channel, answered_at |
| `peer` | actor_id, kind (friend, instance), trust, muted |

**Genre inheritance:** genres named by the source apply; otherwise the headliners' genres; otherwise the venue profile. `origin` makes suggestions explainable.

## Plugin system

| Kind | Does | Examples |
| --- | --- | --- |
| Source | Fetches candidates, often via a shared recipe | venue website, university department, Instagram |
| Enrichment | Attaches annotations | SDG check, accessibility, family suitability |
| UI | Sidebar panel and home-page cards (web components) | SDG profile, organizer profile |
| Output | Passes events on | invitations, Fediverse bridge, Home Assistant sensor |

Pipeline: source → extraction → matching → enrichment → scoring → output.

Every plugin ships a manifest:

```toml
[plugin]
name = "sdg-check"
version = "0.1.0"
kind = "enrichment"

[reads]
fields = ["title", "description", "venue"]
types = ["ExhibitionEvent", "EducationEvent"]

[writes]
namespace = "sdg"
schema = "sdg-result.json"

[needs]
llm_role = "extraction"
network = false

[sharing]
default = "public"
```

Built-in plugins are Rust traits behind feature flags. Third-party plugins run as separate processes and use the same HTTP interface as agents.

## Network model (phase 4)

Every instance keeps its own signed records; open index nodes collect the public ones and make them searchable. Anyone may run an index; nobody owns the data.

Record types: **event**, **observation**, **annotation**, **recipe**, **RSVP**. Precedence on conflict: the venue's own record, then multiply confirmed observations, then single observations. Before fetching, an instance asks the index whether a trusted instance read the source recently and reuses that observation.

Visibility levels: public (in the index), unlisted (link only), circle (members only, never indexed), private (own instance). Public school events are found via topic-and-area subscriptions; internal ones live in circles.

Protocol: AT Protocol (with `community.lexicon.calendar.*`) or ActivityPub (with FEP-8a8e), decided by a prototype. See [ADR 0011](adr/0011-protocol-decided-in-phase-4.md).
