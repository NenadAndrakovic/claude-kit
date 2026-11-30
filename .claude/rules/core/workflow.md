# Development workflow

Every task goes through these phases in order. For feature work, the feature folder is the starting point (see `features.md`).

## Phase 1 — Analysis

- Read everything in the feature folder: brief, documents, mockups (look at images), and the existing `implementation-log.md` if work was already started.
- Understand the requirements and acceptance criteria.
- Map the UI and the backend logic involved.
- List open questions. Ask them before planning if they block the plan.

## Phase 2 — Codebase inspection

- Search the codebase for related code and similar implementations.
- Identify existing logic to reuse and possible duplicates.
- Apply the platform-specific inspection checklist from `rules/<platform>/` if present.

## Phase 3 — Architecture plan

Write the plan into the chat and into the implementation log:

- affected modules / components
- files to create or change, and why
- risks
- the safe approach (and alternatives considered, if any)

## Phase 4 — Approval gate

Stop and wait. Approval means the user explicitly says **"approved"**, **"go"**, or **"proceed"** in response to the plan. Anything else (questions, comments, partial agreement) is not approval — update the plan and ask again.

If the plan changes significantly during implementation, stop and get approval again.

## Phase 5 — Implementation

- Implement in small phases; report after each one.
- Follow existing patterns and code style.
- No large refactors.

## Phase 6 — Review

- Check against the platform's best practices and review checklist (`rules/<platform>/review-checklist.md` if present).
- Check for duplication.
- Validate upgrade safety.
- Verify the result works (run it, check the page / output).

## Phase 7 — Log

- Update the feature's `implementation-log.md` (status, changes, notes for developers, next steps).
- If an architectural decision was made, add an entry to `.claude/docs/decisions.md`.
