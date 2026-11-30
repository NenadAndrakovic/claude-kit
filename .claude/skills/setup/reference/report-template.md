# Local setup report — <project>

_Set up on YYYY-MM-DD by /setup. Local file — not committed._

## Status
✅ Working | ⚠️ Working with warnings | ❌ Not working — <one line why>

## URLs

| What | URL |
|---|---|
| Storefront (<store code>) | https://… |
| Admin | https://…/<admin path> |
| Mail catcher | https://mailhog.<domain> (or Mailpit) |
| DB (from host) | `warden db connect` / port … |
| Other (RabbitMQ, OpenSearch…) | … |

**Admin login:** `admin` / `admin123`

## Verification (Chrome)

| Check | Result | Note |
|---|---|---|
| Storefront home (styled) |  |  |
| Category page |  |  |
| Product page |  |  |
| Frontend JS (Alpine / RequireJS) |  |  |
| Admin login |  |  |
| Extra stores |  |  |
| Logs clean |  |  |
| Mail catcher |  |  |

## Environment
- Type / env name: 
- PHP / DB / search / Node versions: 
- Enabled services: 
- Mode: developer

**Commands**
- Start: `warden env up` · Stop: `warden env stop`
- Shell: `warden shell`
- Magento CLI: `warden shell` → `bin/magento …`
- DB: `warden db connect`

## Frontend
- Stack: <Hyvä (Tailwind + Alpine) | Luma (LESS + Grunt) | …> — theme(s): <Vendor/theme>
- Where to run: <inside container (`warden shell`) | host>
- Watch: `…`
- Build: `…`
- Notes: 

## What was used

| Item | Source |
|---|---|
| Database | provided `<file>` / fresh install |
| env.php | provided (adapted) / generated |
| config.php | repo / provided / default |
| auth.json | project / personal keys (hosts: …) |
| Media | provided / not provided |
| Crypt key | provided / generated / missing |

## Changes made to the environment
- Backups created: 
- Disabled for local use (integrations, 2FA, …): 

## Warnings / to do
- 

## Next steps for the developer
1. 
