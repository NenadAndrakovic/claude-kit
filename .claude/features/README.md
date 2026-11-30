# Features

One folder per feature or task, e.g. `new-carousel/`.

1. Copy `_template/` and rename it to the feature name (kebab-case).
2. Fill in `brief.md` (optional) and drop mockups, docs and screenshots into the folder (`assets/` for images if you like).
3. Run `/feature <feature-name>` in Claude Code.

The agent keeps `implementation-log.md` up to date: status, plan, changed files, notes for other developers, next steps.

Don't commit features from another project into a new project — only `_template/` and this README are part of the kit.
