# 4. SQLite for instances, PostgreSQL for index nodes

- Status: accepted
- Date: 2026-12-15

## Context

A personal instance has one user, little concurrent writing and must be trivial to back up. An index node (phase 4) has many writers and needs geo queries across a whole region.

## Decision

- Instance: SQLite, with the sqlite-vec extension for embeddings.
- Index node: PostgreSQL with PostGIS, as a separate program.

## Consequences

The instance is a single file and needs no database server. The index node is a different binary, so no code has to support both databases at once.
