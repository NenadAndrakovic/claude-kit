# Shell usage

- Prefer built-in tools (Read, Grep, Glob, LS) over shell commands for reading and searching.
- Use Bash only when a built-in tool can't do the job.
- Avoid pipes, command substitution and dynamically generated commands whenever possible.

## Permissions

Permissions are enforced in `.claude/settings.json`:

- **Allowed without asking:** read-only inspection (`ls`, `find`, `grep`, `rg`, `cat`, `head`, `tail`, `wc`, `sort`, `uniq`, `git status/diff/log/show/branch/rev-parse`).
- **Ask first:** anything that writes, deletes, moves, installs, or changes files, git state, or the system.
- **Never:** destructive commands listed under `deny`.

`/setup` declares its own pre-approved setup commands; those don't need extra confirmation while the skill runs.
