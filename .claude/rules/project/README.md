# Project-only rules

Everything in this folder applies to **this project only** and is never overwritten by a kit update.

- `facts.md` — filled in and kept current by `/setup`.
- Add any other `.md` file for project-specific rules, e.g. `coding.md` ("never touch module X", "use vendor prefix Acme_").

Rules here take priority over `rules/core/` and platform rules when they conflict.
