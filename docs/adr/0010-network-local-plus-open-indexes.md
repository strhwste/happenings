# 10. Network: local records plus open index nodes

- Status: accepted
- Date: 2026-12-15

## Context

A central database creates one operator and one point of failure. Pure instance-to-instance following makes network-wide search ("does anyone already cover this venue?") nearly impossible.

## Decision

Every instance keeps its own signed records. Open index nodes, which anyone may run (for example per region), collect public records and offer search, duplicate hints and "recently read" information so instances skip redundant scraping. Instances accept data only from instances they follow and can mute instances.

## Consequences

No single party owns the data. Running an index costs compute, so regional indexes are encouraged. Circle and private records never reach an index.
