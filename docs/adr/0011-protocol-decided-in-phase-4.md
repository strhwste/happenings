# 11. Network protocol is decided in phase 4

- Status: proposed
- Date: 2026-12-15

## Context

Two standards fit: the AT Protocol, which already has community event and RSVP lexicons (used by Smoke Signal) and an architecture of personal data stores plus index services; and ActivityPub with FEP-8a8e, which is compatible with Gancio, Mobilizon and Mastodon. Inventing a third protocol would isolate Happenings.

## Decision

No own protocol. The data model stays neutral (schema.org core) until phase 4. A small prototype then implements both routes and this ADR is replaced by the decision. Happenings' own record types (observation, annotation, recipe) are proposed to the Lexicon Community or as an FEP.

## Consequences

Phases 1 to 3 must not depend on protocol-specific identifiers. A Fediverse bridge is possible in either case.
