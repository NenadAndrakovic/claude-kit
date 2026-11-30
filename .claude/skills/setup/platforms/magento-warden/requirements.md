# Magento 2 on Warden — what a working project needs

For each item: where it comes from, in this order of preference. "Ask" means pause and ask the user.
Source folder: `.claude/project-setup/` (shown as `ps/`).

| # | Item | 1. Provided | 2. Fallback | 3. Otherwise |
|---|---|---|---|---|
| 1 | Codebase | git repo (already cloned) | — | Ask |
| 2 | Warden `.env` | `.env` in repo root | Create with `warden env-init` using name/domain from `ps/setup-notes.md` | Ask for name + domain |
| 3 | `auth.json` (repo.magento.com, private repos, Hyvä) | Project's own: `auth.json` already in the repo root, or `ps/auth/auth.json` → copy to project root. **Always prefer the project's keys** (licences belong to the client) | The user's own keys in `~/.composer/auth.json` — use only for hosts the project's file doesn't cover, and say so in the report | Ask for keys |
| 4 | `app/etc/config.php` | Already in repo (usually committed) | `ps/config/config.php` | Generate: enable all modules (`module:enable --all`) — Magento default |
| 5 | `app/etc/env.php` | `ps/config/env.php` → copy, then **adapt to Warden** (see below) | Generate from `templates/env.php` with Warden defaults | — |
| 6 | Crypt key | From provided `env.php` | `ps/setup-notes.md` | If a DB is provided: **ask** (encrypted config breaks without the original key). If fresh install: generate new |
| 7 | Database | `ps/database/*` → import | — | Ask: fresh `setup:install` or wait for a dump |
| 8 | Media | `ps/media/*` → extract to `pub/media` | — | Skip (placeholder images); mention in report |
| 9 | Hyvä (if `composer.json` requires `hyva-themes/*`) | Keys in `auth.json`, files in `ps/extras/hyva/` | — | Ask for Hyvä packagist key |
| 10 | Admin user | **Always** `admin` / `admin123` (same on every project). Create it, or reset its password if it exists | — | — |
| 11 | Redis/Valkey, RabbitMQ, Varnish, search engine | Whatever the provided `env.php` uses → enable in Warden `.env` | Keep `.env` as is | Ask if `env.php` and `.env` disagree |
| 12 | Private npm registry token | `.npmrc` in the repo or `ps/auth/.npmrc` | — | Ask (only if `npm ci` fails with an auth error) |

## Adapting a provided `env.php` to Warden

Keep everything project-specific (crypt key, cache/session config structure, custom sections). Replace only environment-specific values:

- DB: host `db`, name/user/password `magento`
- Redis/Valkey (cache, page cache, session): host `redis`, port `6379`
- Search (OpenSearch/Elasticsearch): host `opensearch` / `elasticsearch`, port `9200`
- AMQP: host `rabbitmq`
- Varnish: full page cache host `varnish`
- Services used here must be enabled in Warden's `.env` (see item 11).
- `MAGE_MODE`: `developer`
- Remove production-only settings that break locally (e.g. remote CDN/Varnish hosts) — list what was removed in the report.

## Database import

`scripts/import-db.sh <dump>` — handles `.sql`, `.sql.gz`, `.zip`; strips `DEFINER`; imports via `warden db import`.

## After database import (always, in this order)

1. Set base URLs (secure + unsecure, per website/store view) to the local domain(s) in `core_config_data`. Remove/adjust cookie domain and any CDN/media base URLs.
2. `bin/magento setup:upgrade` (the DB may be older than the code).
3. Disable 2FA for local use: `bin/magento module:disable Magento_TwoFactorAuth Magento_AdminAdobeImsTwoFactorAuth` (whichever are enabled). This changes `app/etc/config.php` — **don't commit that change**; note it in the report.
4. Admin: create `admin` / `admin123` (`bin/magento admin:user:create`), or reset its password if it exists.
5. Anonymize: `scripts/anonymize.sql` (check tables/columns first; admin users are not touched).
6. Live integrations: list and ask (payment live mode, ERP/PIM, mail/SMS, analytics, Yotpo-like syncs).
7. `bin/magento indexer:reindex`, `bin/magento cache:flush`.

## Sample data

Product count: `SELECT COUNT(*) FROM catalog_product_entity;`
- 0 → install; 1–49 → ask; 50+ → skip.

Install: `bin/magento sampledata:deploy` → `bin/magento setup:upgrade` → reindex.
`sampledata:deploy` adds packages to `composer.json`/`composer.lock` (needs repo.magento.com keys) — **don't commit those changes**; note it in the report.
On a Hyvä theme sample data works but some content blocks are Luma-styled — mention it.

## Cases to recognise

| Received | Result |
|---|---|
| Everything (DB + env.php + config.php + auth.json + media) | Use all, adapt env.php |
| Only DB | Default config.php (or repo's), generated env.php, **ask for crypt key** |
| Only env.php + config.php, no DB | Ask: fresh install or wait for DB |
| Nothing | Ask: fresh `setup:install` with sample data or not |
