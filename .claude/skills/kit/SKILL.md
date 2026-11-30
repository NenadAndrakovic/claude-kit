---
name: kit
description: Change, add or remove instructions in the .claude kit, or update this project's kit from the master copy. Use when the user runs /kit or asks to change rules, setup steps or other agent instructions.
argument-hint: add | remove | change <description> | update | status
---

# Kit maintenance: $ARGUMENTS

Follow `.claude/rules/core/kit-maintenance.md`.

| Argument | Do |
|---|---|
| `add …` / `remove …` / `change …` | Find the right file, ask the scope (project only / whole kit), show the change, apply after confirmation |
| `update` | Update this project's kit-owned files from the master copy (path in `kit.json`); show the version change and changelog entries |
| `status` | Show this project's kit version vs the master's, and list kit-owned files that differ from the master |
| _(empty)_ | Explain the options above |
