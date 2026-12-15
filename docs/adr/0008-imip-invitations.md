# 8. Calendar invitations via iMIP

- Status: accepted
- Date: 2026-12-15

## Context

Users want suggestions to appear in Gmail, Outlook or any other calendar with yes / no / maybe, and their answers should teach Happenings.

## Decision

Happenings sends standard iMIP emails (`METHOD:REQUEST`, RFC 6047) from its own address to the user's calendar address and reads `REPLY` messages from its mailbox via IMAP. Updates reuse the UID with a higher `SEQUENCE`; cancellations use `METHOD:CANCEL`. Google Calendar API, Microsoft Graph and CalDAV are optional output plugins.

## Consequences

One implementation covers all major calendars without provider-specific OAuth. The instance needs an SMTP/IMAP mailbox.
