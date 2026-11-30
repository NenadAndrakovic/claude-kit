# Project instructions for agents

All rules in `.claude/rules/` are loaded automatically:

- `rules/core/` — applies to every project, any platform.
- `rules/<platform>/` — platform-specific rules (e.g. `rules/magento/`). Only the platform folders present in this project apply.

## Commands

- `/setup` — set up this project locally and report working URLs.
- `/feature <name>` — start or continue work on a feature in `.claude/features/<name>/`.

## Where things are

| What | Where |
|---|---|
| Feature briefs, mockups, docs | `.claude/features/<feature-name>/` |
| Per-feature work log | `.claude/features/<feature-name>/implementation-log.md` |
| Project-specific setup files (DB, config, auth, media) | `.claude/project-setup/` — never commit or print contents |
| Project-wide architecture decisions | `.claude/docs/decisions.md` |

## Project-specific rules and facts

`rules/project/` belongs to this project only (loaded automatically like all rules):
- `rules/project/facts.md` — platform, versions, URLs; filled in by `/setup`
- any other `.md` there — rules that apply to this project only

## Changing these instructions

The user may ask in plain language to add, remove or change a rule or setup step. Follow `rules/core/kit-maintenance.md`.
