# 5. Extractor plugins per channel

- Status: accepted
- Date: 2026-12-15

## Context

A venue publishes through several channels (website, iCal feed, Instagram). Each channel needs a different way of reading it, and those ways change over time.

## Decision

A venue has one or more channels. Each channel picks an extractor: `ical`, `jsonld`, `recipe`, `llm` or `agent`. When a channel is added, the instance tries the cheap extractors first (iCal, JSON-LD, existing recipes) and falls back to LLM extraction or an agent. LLM providers are configured by role (`extraction`, `vision`, `matching`) and can be Ollama, Melli, OpenAI, Anthropic or any OpenAI-compatible endpoint.

## Consequences

Extractors are swappable without touching venue data. Phase 1 needs no LLM at all.
