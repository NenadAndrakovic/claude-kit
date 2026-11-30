---
name: setup
description: Set up this project locally (environment, dependencies, database, services) and report working URLs. Use when the user runs /setup or asks to set up / install the project locally.
allowed-tools: Bash(brew install:*), Bash(brew list:*), Bash(brew --version), Bash(docker info:*), Bash(docker version:*), Bash(docker system df:*), Bash(warden:*), Bash(mutagen version), Bash(git --version), Bash(df:*), Bash(lsof -nP -iTCP:*), Bash(ssh -T:*), Bash(curl -sk:*), mcp__claude-in-chrome__*
---

# Project setup

> DRAFT — being built step by step. Steps 1–8 are placeholders until agreed.

## Inputs

- **Project-specific files:** `.claude/project-setup/` — database, config, auth, media, extras, and `setup-notes.md` (the user's instructions for this project; read it first and follow it).
- **Platform logic:** `platforms/<platform>/requirements.md` — what a working project needs, and for each item: use provided → fallback → create default → ask.

Never commit or print the contents of files from `project-setup/` (credentials, customer data).

## Step 0 — Detect platform and environment

1. Read `.claude/project-setup/setup-notes.md` and list what's present in `.claude/project-setup/`.
2. Detect the platform from project files:
   - Magento 2: `composer.json` requires `magento/product-*` or `magento/magento2-base`, `bin/magento` exists
   - WordPress: `wp-config.php` / `wp-config-sample.php`, `wp-content/`
   - Shopify theme: `config/settings_schema.json`, `layout/theme.liquid`
3. Pick the matching folder in `platforms/` (e.g. `platforms/magento-warden/`). If it doesn't exist, stop and tell the user this platform isn't supported by the kit yet.
4. Check the environment file (Warden-based platforms):
   - **`.env` exists with Warden settings** (`WARDEN_ENV_NAME`, `WARDEN_ENV_TYPE`): use it.
   - **No `.env`:** take the env name and domain from `setup-notes.md` (ask if missing), then create it with `warden env-init <name> <type>`.
   - **Pause and ask the user** if:
     - `.env` exists but has no Warden settings
     - `WARDEN_ENV_TYPE` doesn't match the detected platform
     - the env name or domain is already used by another Warden project
     - PHP / DB versions in `.env` conflict with `composer.json`
5. Build an **inventory** from `requirements.md`: for every item, which source will be used (provided / fallback / default / ask). Show it to the user and resolve all "ask" items before Step 1.
6. Write what was detected into `.claude/rules/project/facts.md`.

## Step 1 — Prerequisites check

Check everything, then report one table (tool / status / action taken). **Missing tools are installed** with Homebrew; tell the user what you're installing before you start.

| Check | Needed for | How to check | If missing / failing |
|---|---|---|---|
| Homebrew | all | `brew --version` | Ask the user to install it (needs their password): `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"` |
| Git | all | `git --version` | `brew install git` |
| Git access to the repo's remote | all | `ssh -T git@<host>` (or the repo's HTTPS remote) | Ask: SSH key not set up for this host |
| Docker running | Warden platforms | `docker info` | Not installed → ask which runtime the user uses (Docker Desktop / OrbStack) and install it with `brew install --cask <name>`; installed but not running → ask the user to start it, then re-check |
| Warden | Warden platforms | `warden version` | `brew install wardenenv/warden/warden` |
| Warden global services | Warden platforms | `warden svc ps` | `warden svc up` |
| Mutagen (macOS) | Warden platforms | `mutagen version` | `brew install mutagen-io/mutagen/mutagen` |
| Ports 80 / 443 | Warden platforms | `lsof -nP -iTCP:80 -sTCP:LISTEN` (and 443) | Used by something other than Warden's Traefik → pause and ask |
| Composer auth | Magento / Composer projects | see `platforms/<platform>/requirements.md` (auth.json) | Ask for keys |
| Free disk space | all | `df -g` on the volume holding the project and Docker data | Below minimum → **ask** whether to continue (don't stop) |

### Free disk space minimum

Measured on existing projects (Nov 2026): Magento code 1–2.3 GB, Magento DB volumes up to 8.6 GB, search volumes up to 2 GB; WordPress code ≤ 1.1 GB, DB ≤ 350 MB.

- **Magento:** 20 GB **or** 3 × uncompressed dump size + media archive size + 5 GB — whichever is larger.
- **WordPress:** 5 GB **or** 3 × uncompressed dump size + uploads archive + 2 GB — whichever is larger.
- Add 8 GB if Docker images for this stack haven't been pulled yet (first project on this machine).

## Step 2 — Environment and secrets

Follow `platforms/<platform>/requirements.md` for each file's source (provided → fallback → default → ask). Order:

1. **Composer auth** — put `auth.json` in place (project's keys first, see requirements).
2. **Platform config** — e.g. Magento `app/etc/config.php`: repo → `project-setup/config/` → platform default.
3. **Environment config** — e.g. Magento `app/etc/env.php`:
   - provided → copy, then adapt environment-specific values to Warden (hosts, credentials, mode)
   - not provided → generate from the platform template
4. **Local services follow the project's config.** Whatever the project's config uses (Redis/Valkey, RabbitMQ, Varnish, search engine) is enabled in Warden's `.env` (`WARDEN_REDIS`, `WARDEN_RABBITMQ`, `WARDEN_VARNISH`, `WARDEN_OPENSEARCH`/`WARDEN_ELASTICSEARCH`). If the provided config and `.env` disagree, pause and ask. With no provided config, keep what `.env` has.
5. **Crypt key** — from the provided config → `setup-notes.md`. If a database will be imported and no key is available, ask before Step 4.
6. **Never overwrite without a backup.** If the target file already exists, copy it to `<file>.bak-YYYYMMDD-HHMM` first and mention it in the report.
7. Never print secrets (keys, passwords, tokens) in the chat or the report — say "set" / "missing" instead.

## Step 3 — Dependencies and frontend workflow

Run everything inside the environment's containers (e.g. `warden env exec -T php-fpm …`), not on the host.

### 3a. Backend dependencies

- Install from the lock file only (Magento: `composer install`, **never** `composer update`).
- Patches (e.g. `cweagans/composer-patches`, Magento quality patches) apply during install — check the output for patches that failed to apply.
- Lock-file conflicts or missing packages → pause and ask.

### 3b. Frontend workflow

**Detect** the frontend stack the project actually uses and set up exactly that — never introduce a different tool. The platform's `frontend.md` defines detection and setup per stack.

Goal: the developer can start their own watch/build scripts immediately.

- Install frontend dependencies (from lock files: `npm ci` when a lock file exists).
- Put any required config in place (generated from the platform's defaults when missing).
- Run **one initial build** so the site renders with correct styles.
- **Do not** start watchers or long-running dev servers — the developer runs those.
- Private npm registries: use `.npmrc` from the repo or `project-setup/auth/.npmrc`. Missing token → ask.
- Record the exact commands the developer needs for the final report.

## Step 4 — Database and data

Platform details (scripts, post-import steps) are in `platforms/<platform>/requirements.md`.

1. **Existing local DB** (re-running `/setup`): ask — keep it, or drop and re-import.
2. **Choose the dump:** one file in `project-setup/database/` → use it; several → ask which; none → see "No dump" below.
3. **Before import:** check the uncompressed size against free disk space (Step 1 formula).
4. **Import** with the platform's import script (strips `DEFINER` clauses, shows progress).
5. **After import — always:**
   1. Run the platform's post-import steps (local URLs, admin `admin` / `admin123`, 2FA off, schema upgrade).
   2. **Anonymize customer data** with the platform's anonymize script. Check tables/columns exist first; skip missing ones. List any third-party tables that look like they hold personal data (emails, names, addresses, phones) and ask whether to anonymize them too.
   3. List live integrations that could act on real systems (payment live mode, ERP/PIM sync, mail/SMS providers, analytics, cron jobs calling external APIs) — **ask before disabling** anything you're unsure about.
   4. Reindex, flush cache.
6. **Catalog check** (platforms with a catalog): count products.
   - **0 products** → install the platform's sample data.
   - **1–49 products** → ask: install sample data or keep as is.
   - **50+** → keep as is.
7. **No dump:** ask — fresh install (then the catalog check above applies: empty → sample data) or wait for a dump.
8. **Media:** archive in `project-setup/media/` → extract to the platform's media folder. Not provided → note in the report.

## Step 5 — Start services

1. Start the environment (Warden: `warden env up`).
2. Wait until the database and search containers are healthy (`warden env ps`), max ~2 minutes; then continue or report.
3. Platform mode for local work (Magento: `bin/magento deploy:mode:set developer`).
4. Local domain resolves and HTTPS is trusted. If not: `warden sign-certificate <domain>` (and for each extra store domain).

## Step 6 — Verify in Chrome

Verification is done **in a real Chrome browser** with Claude in Chrome (`mcp__claude-in-chrome__*` tools). If those tools aren't available, tell the user to start Claude Code with `claude --chrome` (or run `/chrome`) and make sure the Claude in Chrome extension is installed and connected — then continue. Don't fall back to curl-only checks without telling the user.

Open a new tab (don't reuse the user's tabs). For each check, record ✅ / ❌ and a short note. Take a screenshot of the storefront home page and the admin dashboard for the report.

| # | Check | Pass when |
|---|---|---|
| 1 | Storefront home | Loads, no error page, **styled** (theme CSS applied, not raw HTML) |
| 2 | Category page | Pick one from the DB; products listed, images or placeholders shown |
| 3 | Product page | Pick one; price, add-to-cart button visible |
| 4 | Frontend JS | Console has no errors from the theme; Hyvä: Alpine present (`window.Alpine`); Luma: RequireJS loads without 404s |
| 5 | Admin login | Log in as `admin` / `admin123`, dashboard loads |
| 6 | Extra stores | Each additional website / store view domain loads (check 1 only) |
| 7 | Logs | No new entries in the platform's error logs during the checks (Magento: `var/log/exception.log`, `var/log/system.log`) |
| 8 | Mail catcher | Mail UI loads |

Not part of setup: placing test orders or submitting forms.

**On failure:** try one fix that fits the symptom (cache flush, reindex, clear generated static files, rebuild frontend), then re-check. Still failing → stop, report what failed, what was tried, and the relevant log lines. Close the tab when done.

## Step 7 — Final report

Fill in `reference/report-template.md`, save it as `.claude/project-setup/setup-report.md` (local only, not committed), and show it in the chat. It must contain everything a developer needs to start working: URLs, admin login, frontend stack with commands, environment commands, what was provided vs generated, and open warnings.

Also update `.claude/rules/project/facts.md`.

## Step 8 — Failure handling and resume

These rules apply during every step.

### Progress file

After each step, record its result in `.claude/project-setup/.setup-progress` (one line per step: step number, status `done` / `failed` / `skipped`, timestamp, short note).
When `/setup` starts and this file exists, show it and ask: **continue from the failed / next step**, or **start over**.

### On failure

1. Try **one** fix that matches the error (e.g. missing directory permissions, cache flush, restarting a container, re-running a failed install once).
2. Still failing → **stop** and report:
   - which step and command failed
   - what was tried
   - the relevant output / log lines (no secrets)
   - 1–2 suggested options for the user to choose from
3. Mark the step `failed` in the progress file.

### Never without explicit permission

- delete Docker volumes or Warden environments
- drop a database that wasn't created in this run
- change files outside the project folder and `~/.warden`
- `composer update`, `git reset`, `git checkout` of tracked files, or any force push
