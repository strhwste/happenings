# Recipes

A recipe tells Happenings how to read one source. Recipes are **declarative only** ([ADR 0006](../docs/adr/0006-declarative-recipes-only.md)): no scripts, no code.

Each recipe is a folder:

```text
recipes/
└── open-ground-website/
    ├── recipe.toml        the recipe
    ├── test-page.html     a saved copy of the page
    └── expected.json      the events the recipe must extract from test-page.html
```

## recipe.toml

```toml
[recipe]
id = "open-ground-website"
version = "1.0.0"
source_url = "https://…"
strategy = "css"            # "ical" | "jsonld" | "css"

# Only for strategy = "css"
[css]
item = "article.event"
title = "h2"
start = "time[datetime]@datetime"
url = "a@href"
artists = ".lineup li"

[defaults]
venue = "Open Ground"
schema_type = "MusicEvent"
```

`selector@attribute` reads an attribute instead of the text content.

## Rules

- Bump `version` whenever selectors change; keep a short note in the pull request.
- Always update `test-page.html` and `expected.json` together.
- Respect the site's robots.txt and text-and-data-mining reservations. If a site opts out, do not add a recipe.
