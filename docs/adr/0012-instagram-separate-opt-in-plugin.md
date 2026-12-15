# 12. Instagram as a separate, opt-in channel plugin

- Status: accepted
- Date: 2026-12-15

## Context

Some venues announce events only on Instagram, often in Stories. Stories require login and expire after 24 hours; automated collection violates Meta's terms and puts the user's account at risk.

## Decision

Instagram support lives in a separate repository (`happenings-instagram`) as a channel plugin. Public posts are read logged out at low frequency. Stories are an explicit opt-in that requires a secondary account and shows a clear warning. Images go to a vision model, the extracted facts go to matching, and the images are deleted.

## Consequences

The core repository contains no code that breaks platform terms. Users decide per venue whether to enable the channel.
