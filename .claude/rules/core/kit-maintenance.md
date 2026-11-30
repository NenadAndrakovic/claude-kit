# Changing the kit's instructions

The user can change instructions by editing files directly, or by asking you in plain language ("add a rule…", "remove the step that…", "change how … works"). The `/kit` command does the same thing; plain language is equally valid.

## Ownership

| Owned by | Files | Notes |
|---|---|---|
| **Kit** (shared, same in every project) | `CLAUDE.md`, `README.md`, `settings.json`, `kit.json`, `CHANGELOG.md`, `rules/core/`, `rules/<platform>/`, `skills/`, `features/_template/`, `features/README.md`, `project-setup/README.md`, `project-setup/.gitignore`, `project-setup/setup-notes.md` (template) | Overwritten by a kit update |
| **Project** (this project only) | `rules/project/`, `project-setup/*` (data, filled notes, report), `features/<name>/`, `docs/decisions.md` | Never touched by a kit update |

Personal, uncommitted overrides: `.claude/settings.local.json` and `CLAUDE.local.md` (Claude Code standard files).

## When asked to change an instruction

1. **Find the right file** using the ownership table and the folder map in `README.md`. Search for existing rules on the same topic first — change them rather than adding a duplicate or contradicting rule.
2. **Ask the scope** unless the user already said it:
   - **This project only** → write to `rules/project/` (never edit kit-owned files for a project-only change).
   - **The kit (all projects)** → edit the kit file in this project **and** the same file in the master copy (`master` in `kit.json`), if it's reachable.
3. **Show the exact change** (file + before/after) and apply it after the user confirms.
4. For kit changes:
   - add an entry to `CHANGELOG.md` (in both copies) and bump `version` in `kit.json` (both copies)
   - update `README.md` if the change affects structure, commands, steps or a listed decision
   - remind the user to commit the master copy to git
5. Keep files consistent: if a rule is mentioned in several places (e.g. a setup step in `SKILL.md` and the README table), update all of them.

## Updating a project from the master kit

Copy kit-owned files from the master into the project; never touch project-owned files. Only update platform folders the project still has (don't re-add deleted ones). If the project's `settings.json` differs from the master, show the difference and ask before overwriting. Report the version change (from `kit.json`) and the `CHANGELOG.md` entries in between.
