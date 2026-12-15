# Security

## Security model

- **No executable code from the network.** Shared recipes are declarative (feed URL, JSON-LD mapping, CSS selectors). A feature that downloads and runs code is a security bug.
- **Plugin manifests are enforced.** A plugin can only read and write what its manifest declares and the instance approved.
- **Private data stays private.** Circle and private events, RSVPs within circles, and images (flyers, story screenshots) never reach an index node.
- **Secrets live in `.env`.** API keys, mailbox credentials and tokens are never stored in the database or in recipes, and never logged.
- **Public instances need an admin token.** Settings and plugin installation require it once an instance is reachable from the internet.

## Reporting a vulnerability

Please do not open a public issue for security problems. Use GitHub's private vulnerability reporting for this repository (Security tab → Report a vulnerability). You will get an answer as soon as possible.
