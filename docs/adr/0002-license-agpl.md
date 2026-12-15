# 2. License: AGPL-3.0-or-later

- Status: accepted
- Date: 2026-12-15

## Context

Happenings is meant as a commons: shared event data, shared recipes, self-hosted instances. Related projects (Gancio, Mobilizon, the Lemmy ActivityPub library) use the AGPL.

## Decision

Happenings is licensed under the GNU Affero General Public License v3.0 or later.

## Consequences

Anyone running a modified Happenings as a network service must publish their changes. Dependencies must be AGPL-compatible. Plugins that run as separate processes and talk over HTTP may choose their own license.
