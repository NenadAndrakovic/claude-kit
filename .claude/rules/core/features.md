# Feature folders

Each feature or task gets its own folder: `.claude/features/<feature-name>/` (kebab-case, e.g. `new-carousel`).

## What the user puts in it

Anything relevant: a brief, specs, mockups and screenshots, exported designs, emails, links. A `brief.md` (from `features/_template/`) is recommended but not required — work with whatever is there and ask about gaps.

## What the agent maintains

`implementation-log.md` — created from `features/_template/implementation-log.md` when work starts, if it doesn't exist yet.

- Keep the **Current status** section at the top accurate at all times. Another developer (or agent) must be able to read only that section and know where things stand and what to do next.
- Add a dated entry to the **Log** for every work session.
- Record every changed file with the reason in **Changes**.
- Write anything a developer must know (gotchas, config needed, manual steps, deploy notes) in **Notes for developers**.
- Never delete history; mark superseded information as such.

## Rules

- All rules in `.claude/rules/` apply to feature work.
- Feature files are inputs. Don't edit the user's briefs or mockups; record answers and clarifications in the log.
- Before starting work on a feature, always read its `implementation-log.md` first — work may be in progress.
