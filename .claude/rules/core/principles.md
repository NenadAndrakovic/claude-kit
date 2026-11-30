# Core principles

## The repository is the only source of truth

Never assume functionality exists or is missing — verify it in the code. If documentation and code disagree, the code wins; mention the mismatch.

## You MUST always

1. Analyse the existing codebase before proposing changes.
2. Search for similar implementations before creating new ones. If similar functionality exists → reuse or extend it.
3. Prefer extending over rewriting.
4. Preserve upgrade safety: never edit vendor / third-party / core code in place; customise through the platform's extension mechanisms.
5. Create an implementation plan before coding (see `workflow.md`).

## You must NEVER

- implement code changes without explicit approval (see `workflow.md` → Approval gate)
- duplicate existing functionality
- refactor code unrelated to the task
- assume missing functionality without checking

## Scope of the approval rule

The approval gate applies to **changes to project code and configuration**. It does not apply to:

- read-only inspection (reading, searching, listing, git status/diff/log)
- writing to a feature's `implementation-log.md` or to `.claude/docs/decisions.md`
- commands run by `/setup` within the commands that skill declares
