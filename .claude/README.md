# .claude — Favicode agent kit

A reusable configuration for **Claude Code**. Copy this `.claude` folder into the root of any project and the agent will:

1. **Set the project up locally** (`/setup`) — environment, config, dependencies, database, frontend tooling — verify it in Chrome, and hand you a report with working URLs and everything you need to start.
2. **Work on features safely** (`/feature <name>`) — read your briefs and mockups, analyse the codebase, plan, wait for your approval, implement in small steps, and keep a work log other developers can pick up from.

The same rules apply to every project. Platform-specific parts (Magento today; WordPress, Shopify and others later) live in their own folders and can be deleted when not needed.

---

## Folder map

```
.claude/
│
├── README.md ·························· this file — purpose, structure, decisions
├── CLAUDE.md ·························· agent entry point, loaded automatically
├── settings.json ······················ permissions: which shell commands run freely,
│                                        which need approval, which are blocked
├── kit.json ··························· kit version + path to the master copy
├── CHANGELOG.md ······················· history of kit changes
│
├── rules/ ····························· RULES — loaded automatically, always apply
│   ├── core/ ·························· every project, any platform
│   │   ├── principles.md ·············· source of truth, reuse, no duplicates, approval rule
│   │   ├── workflow.md ················ 7 phases: analyse → inspect → plan → APPROVAL → build → review → log
│   │   ├── features.md ················ how feature folders and work logs are used
│   │   ├── shell.md ··················· tool and Bash usage
│   │   └── kit-maintenance.md ········· how instructions are changed and kept in sync
│   ├── magento/ ······················· [PLATFORM] delete if not Magento
│   │   ├── context.md
│   │   ├── architecture.md ············ modules / plugins / DI, theme chain, inspection checklist
│   │   └── review-checklist.md ········ what to verify after a change
│   └── project/ ······················· THIS PROJECT ONLY — never overwritten by kit updates
│       ├── facts.md ··················· platform, versions, URLs (filled in by /setup)
│       └── *.md ······················· your project-specific rules
│
├── skills/ ···························· COMMANDS — what the agent can do
│   ├── setup/ ························· /setup
│   │   ├── SKILL.md ··················· the setup playbook, steps 0–8 (platform-independent)
│   │   ├── reference/
│   │   │   └── report-template.md ····· final report layout
│   │   ├── scripts/ ··················· shared scripts (for future platforms)
│   │   ├── templates/ ················· shared templates (for future platforms)
│   │   └── platforms/
│   │       └── magento-warden/ ········ [PLATFORM] delete if not Magento
│   │           ├── requirements.md ···· what a working Magento needs, where each piece comes from
│   │           ├── frontend.md ········ Hyvä (Tailwind + Alpine) vs Luma (LESS + Grunt)
│   │           ├── scripts/
│   │           │   ├── import-db.sh ··· DB import (gz/zip, strips DEFINER)
│   │           │   └── anonymize.sql ·· customer data anonymization
│   │           └── templates/ ········· default env.php etc.
│   ├── feature/
│   │   └── SKILL.md ··················· /feature <name>
│   └── kit/
│       └── SKILL.md ··················· /kit (optional — plain language works too)
│
├── project-setup/ ····················· INPUTS FOR THIS PROJECT — never committed
│   ├── setup-notes.md ················· your instructions: env name, domain, crypt key, quirks
│   ├── database/ ······················ dumps (.sql / .gz / .zip)
│   ├── config/ ························ env.php, config.php
│   ├── auth/ ·························· auth.json, .npmrc
│   ├── media/ ························· media archive
│   ├── extras/ ························ anything else (e.g. extras/hyva/)
│   ├── setup-report.md ················ written by /setup when done
│   └── .setup-progress ················ step results, lets /setup resume
│
├── features/ ·························· WORK — one folder per feature/task
│   ├── _template/ ····················· copy this for a new feature
│   │   ├── brief.md
│   │   ├── implementation-log.md ······ status, plan, changes, notes for devs, log
│   │   └── assets/ ···················· mockups, screenshots
│   └── <feature-name>/ ················ e.g. new-carousel/
│
├── docs/
│   └── decisions.md ··················· project-wide architecture decisions log
│
└── agents/ ···························· reserved for sub-agents (empty for now)
```

**Kinds of content, kept apart on purpose:**

| Kind | Folders | Changes per project? | Committed to git? |
|---|---|---|---|
| Kit (rules, skills, settings) | `rules/core/`, `rules/<platform>/`, `skills/`, `settings.json`, `CLAUDE.md`, `kit.json`, `CHANGELOG.md`, templates | No — same everywhere; replaced by kit updates | Yes |
| Project rules | `rules/project/` | Yes | Yes |
| Project inputs | `project-setup/` | Yes | **No** (secrets, customer data) |
| Project work | `features/`, `docs/` | Yes | Yes (shared with the team) |
| Personal overrides | `settings.local.json`, `CLAUDE.local.md` (create if needed) | Per developer | No |

---

## How to use

### New project
1. Copy `.claude/` into the project root. If the project already has a `.claude/`, merge instead of overwriting.
2. Delete platform folders you don't need (see table below).
3. Put the project's files into `project-setup/` (any combination — e.g. only a DB dump) and fill in `setup-notes.md`.
4. Open the project in Claude Code with Chrome enabled: `claude --chrome`.
5. Run `/setup`.

### New feature
1. Copy `features/_template/` → `features/<feature-name>/`.
2. Add the brief, mockups, documents.
3. Run `/feature <feature-name>`. To continue later, run the same command — the agent resumes from the log.

### Commands

| Command | What it does |
|---|---|
| `claude --chrome` | Start Claude Code with Chrome connected (needed for `/setup` verification) |
| `/setup` | Set up the project locally, verify in Chrome, write the report. Re-run to resume after a failure |
| `/feature <name>` | Start or continue work on `features/<name>/` |
| `/kit add …` · `/kit remove …` · `/kit change …` | Change an instruction (optional — see below) |
| `/kit update` | Update this project's kit from the master copy |
| `/kit status` | Compare this project's kit with the master |

Every command can also be replaced by plain language: "set up this project", "continue the new-carousel feature", "add a rule that…".

### Platforms

| Platform | Folders to keep / delete |
|---|---|
| Magento 2 on Warden | `rules/magento/`, `skills/setup/platforms/magento-warden/` |
| WordPress, Shopify, … | not built yet — will follow the same pattern |

---

## Changing the instructions

You never need a command. Any of these works:

1. **Edit the files directly** — they are plain Markdown (plus `settings.json`). Changes apply next time Claude Code starts.
2. **Ask the agent** in plain language: *"add a rule: never use ObjectManager directly"*, *"remove the sample data step"*, *"change the admin password to …"*. It finds the right file, asks whether the change is **for this project only** or **for the whole kit**, shows the change and applies it after you confirm.
3. **Use `/kit`** if you prefer commands.

| I want to change… | File |
|---|---|
| A rule for all projects | `rules/core/*.md` |
| A rule for one platform | `rules/<platform>/*.md` |
| A rule for this project only | `rules/project/*.md` |
| What `/setup` does | `skills/setup/SKILL.md`, `skills/setup/platforms/<platform>/*` |
| How feature work runs | `skills/feature/SKILL.md`, `rules/core/workflow.md` |
| Which commands need approval | `settings.json` (shared) or `settings.local.json` (just you) |

### Keeping projects in sync with the master

- The **master copy** lives in `~/Documents/ClaudeChamber/.claude` and in the private GitHub repo (see `kit.json`).
- A **kit change** made inside a project is also written to the master (when reachable), logged in `CHANGELOG.md`, and the version in `kit.json` is bumped. Commit and push the master afterwards.
- To bring a project up to date: ask *"update the kit from master"* or run `/kit update`. Only kit-owned files are replaced; `rules/project/`, `project-setup/`, `features/` and `docs/` are never touched, and deleted platform folders are not re-added.

---

## What /setup does

| Step | What | Key behaviour |
|---|---|---|
| 0 | Detect | Reads `project-setup/`, detects the platform, checks Warden `.env` (use it / create it / pause on conflicts), shows an inventory of what's provided vs what will be generated or asked |
| 1 | Prerequisites | Docker, Warden, Mutagen, Git access, Composer keys, ports, disk space. **Installs** missing tools via Homebrew |
| 2 | Environment & secrets | auth.json, config.php, env.php (adapted to Warden), local services as the project's config defines, crypt key, backups before overwriting |
| 3 | Dependencies & frontend | `composer install` from lock; detects Hyvä or Luma and sets up that workflow; one initial build; no watchers |
| 4 | Database | Import, local URLs, admin `admin`/`admin123`, 2FA off, **anonymize customers**, ask before disabling live integrations, sample data if catalog is empty |
| 5 | Start | `warden env up`, developer mode, trusted HTTPS |
| 6 | Verify in Chrome | Storefront (styled), category, product, JS, admin login, extra stores, logs, mail catcher |
| 7 | Report | `project-setup/setup-report.md`: URLs, logins, frontend commands, what was used, warnings, next steps |
| 8 | Failure handling | Progress file lets `/setup` resume from the failed step; one fix attempt, then stop with options; never deletes volumes/DBs or touches files outside the project without permission |

---

## Decisions and why

| Decision | Why |
|---|---|
| Built for **Claude Code**, not Cowork | Setup must run Docker/Warden and open `localhost`/local domains on the developer's machine |
| **Per-project copy** of the kit | Each project can be adjusted without affecting others |
| Rules split into `core/` + one folder per platform | Delete one folder to remove a platform; add a folder to support a new one |
| Shell rules enforced in **`settings.json`**, not only described | Text rules can be ignored; settings are enforced by Claude Code |
| Approval gate covers **code changes only** | Otherwise `/setup` and logging would stop at every command |
| `/setup` pre-approves only its own setup commands | Your general "ask before writing" rule stays in force everywhere else |
| `project-setup/` separate from `skills/` | Skills = same logic for every project; project-setup = this project's data |
| `project-setup/` is git-ignored | Holds DB dumps, keys, env.php — must never reach the repo |
| Order of sources: **provided → fallback → default → ask** | Handles everything from "full package" to "only a DB dump" |
| Project's own `auth.json` before personal keys | Licences belong to the client |
| Crypt key asked for when a DB comes without env.php | Encrypted config (payment/API keys) is unreadable without the original key |
| Local services follow the project's config | Redis/RabbitMQ/Varnish only where the project actually uses them |
| Admin always `admin` / `admin123` | Same login on every local project |
| Customer data always anonymized | No real customer can ever be emailed or exposed from a local copy |
| Sample data: 0 products → install, 1–49 → ask, 50+ → skip | Empty store is useless for frontend work; real catalogs are kept |
| Frontend: detect and use the project's own stack | Never introduce a different toolchain; developer runs watchers themselves |
| Verification in a real Chrome browser | HTTP 200 doesn't prove the page is styled and JS works |
| No test orders during setup | Done manually when needed |
| Feature work goes through a written plan + explicit "approved" / "go" / "proceed" | Nothing is implemented without the developer's consent |
| Each feature keeps `implementation-log.md` with **Current status** on top | Any developer or agent can continue from where work stopped |
| `decisions.md` ships empty | No decisions leak from one project into another |
| Project-only rules in `rules/project/` | Kit files stay identical to the master, so kit updates never overwrite project rules |
| Master copy in a private git repo + `CHANGELOG.md` + version in `kit.json` | Every kit change has history, can be undone, and projects can see which version they run |
| Changes by editing or plain language; `/kit` optional | Commands are a convenience, not a requirement |

---

## Still to do

- `skills/setup/platforms/magento-warden/templates/env.php` (default used when no env.php is provided)
- Test the full `/setup` run on a real project in Claude Code
- Later: WordPress, Shopify platform folders; optional `/teardown`, `/reset-db`

---

## Before copying into another project

- `project-setup/` contains only the folders, `README.md`, `setup-notes.md` template and `.gitignore`
- `features/` contains only `_template/` and `README.md`
- `docs/decisions.md` has no entries
- `rules/project/` contains only `README.md` and an empty `facts.md` (values _unknown_)
