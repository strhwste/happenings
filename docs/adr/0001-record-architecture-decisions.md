# 1. Record architecture decisions

- Status: accepted
- Date: 2026-12-15

## Context

Happenings is built by people and AI coding agents over many months. Decisions must stay visible and must not be undone by accident.

## Decision

Every significant decision is recorded as a short ADR in `docs/adr/`, numbered, with status, context, decision and consequences. A decision is changed only by a new ADR that supersedes the old one.

## Consequences

Agents read the ADRs before working (see `AGENTS.md`). Pull requests that contradict an ADR must add a superseding ADR.
