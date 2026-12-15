# Research notes

Summary of the research behind Happenings (December 2026). Not legal advice.

## Related projects

| Project | What it does | Relation |
| --- | --- | --- |
| [Gancio](https://gancio.org) | Community calendar with ActivityPub, ICS and RSS | Source and possible target |
| [Mobilizon](https://joinmobilizon.org) | Federated groups and events | Source and possible target |
| [Smoke Signal](https://smokesignal.events/about) | Events and RSVPs on the AT Protocol, community lexicons, Rust | Partner for the data standard |
| [Event Bridge for ActivityPub](https://wordpress.org/plugins/event-bridge-for-activitypub/) | WordPress events into the Fediverse | Source |
| [Koalagator](https://rubydoc.info/gems/koalagator/5.0.0) | Community calendar (Calagator fork) | Related |
| [kulturdaten.berlin](https://technologiestiftung-berlin.de/en/projects/kulturdatenberlin) | Open culture-data API for Berlin | Model for the data schema |
| [Litfaß](https://github.com/David-Sat/litfass) | AI agent curates local events into a static page | Similar spirit; contact |
| [Flypost](https://github.com/benjaminmower/Flypost) | Agentic schema.org event data layer for LLMs | Similar spirit; contact |
| Bandsintown, Songkick, Resident Advisor | Closed event and artist-tracking platforms | Not usable as open data |
| [Ticketmaster Discovery API](https://developer.ticketmaster.com/products-and-docs/apis/getting-started/) | Large-venue events, free key, 5,000 calls/day | Optional source plugin |

## Standards

- [schema.org Event](https://schema.org/Event) and its subtypes (MusicEvent, TheaterEvent, DanceEvent, ExhibitionEvent …)
- [FEP-8a8e](https://fediverse.codeberg.page/fep/fep/8a8e/): common use of the ActivityStreams `Event` type
- [Lexicon Community](https://docs.smokesignal.events/blog/community-lexicons): `community.lexicon.calendar.event` and `.rsvp` on the AT Protocol
- [AT Protocol NSIDs](https://atproto.com/specs/nsid) (own types under your own domain) and [DIDs](https://atproto.com/specs/did) (`did:plc`, `did:web`)
- [W3C Web Annotation Data Model](https://www.w3.org/TR/annotation-model) as the model for plugin annotations
- iCalendar (RFC 5545) and iMIP (RFC 6047) for feeds and invitations

## Music services

| Service | Access | Notes |
| --- | --- | --- |
| [ListenBrainz](https://listenbrainz.readthedocs.io/en/latest/users/api/statistics.html) | Open, user token | Top artists with MusicBrainz IDs |
| [Last.fm](https://www.last.fm/api/show/user.getTopArtists) | Free API key | Top artists per period |
| [Spotify](https://developer.spotify.com/documentation/web-api/tutorials/february-2026-migration-guide) | Development Mode since Feb 2026: Premium, one client ID per developer, max 5 users | Fine for one instance per person |
| [Apple Music](https://developer.apple.com/musickit) | Paid Apple Developer Program | Library, favorites, Replay |
| [Bandsintown](https://help.artists.bandsintown.com/en/articles/7053475-what-is-the-bandsintown-api) | For artists only, written approval otherwise | Do not use |

## Legal notes (Germany/EU)

- **Text and data mining** ([§ 44b UrhG](https://www.gesetze-im-internet.de/urhg/__44b.html)): copies of lawfully accessible works may be made for TDM unless the rights holder reserved this in machine-readable form; copies must be deleted when no longer needed. → Respect robots.txt and TDM reservations, discard raw HTML after extraction.
- **Database rights** ([§ 87b UrhG](https://www.gesetze-im-internet.de/urhg/__87b.html)): substantial parts of a database are protected, including repeated systematic extraction of small parts. → Share organizers' own sources; keep data from large portals local.
- **Copyright on images:** flyers and story images are only processed locally and deleted after extraction.
- **GDPR:** RSVPs and friend relations are personal data → opt-in, visibility limited to followers or circles.
- **Instagram:** logged-out access to public data carries less legal risk than logged-in collection; Meta's terms forbid automated collection without permission. Stories require login and are therefore opt-in only, in a separate repository.
