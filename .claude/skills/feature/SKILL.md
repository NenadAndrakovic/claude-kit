---
name: feature
description: Start or continue work on a feature whose briefs, mockups and docs are in .claude/features/<name>/. Use when the user runs /feature <name> or asks to work on a feature folder.
argument-hint: <feature-name>
---

# Feature work: $ARGUMENTS

Follow `.claude/rules/core/workflow.md` and `.claude/rules/core/features.md`. All rules in `.claude/rules/` apply.

## 1. Locate the feature

- Folder: `.claude/features/$ARGUMENTS/`.
- If no name was given or the folder doesn't exist: list the folders in `.claude/features/` (except `_template`) and ask which one.

## 2. Load the context

1. If `implementation-log.md` exists, read it **first**. Work may be in progress — continue from **Current status → Next steps** rather than starting over. Tell the user where things stand.
2. If it doesn't exist, create it from `.claude/features/_template/implementation-log.md`, fill in the feature name and date, status `Analysis`.
3. Read every other file in the folder, including subfolders. Look at images and mockups — describe what you see that matters for the implementation.

## 3. Work through the phases

Run Phases 1–7 from `workflow.md`. Feature-specific points:

- **Phase 1:** summarise your understanding of the feature back to the user in a few lines, plus open questions. Wait for answers if they block the plan.
- **Phase 3:** write the plan into the log under **Plan**, set status `Awaiting approval`.
- **Phase 4:** stop. Only "approved", "go" or "proceed" counts. Record the approval in the log.
- **Phase 5:** status `In progress`. After each small phase, update **Changes** and the **Log**.
- **Phase 6:** status `Ready for review` when verified.
- **Phase 7:** make sure **Current status** and **Notes for developers** are complete.

## 4. Before ending any session

Even if work stops mid-way, update the log: **Current status** (status, summary, next steps, blockers) and a dated **Log** entry. Never leave the log out of date.
