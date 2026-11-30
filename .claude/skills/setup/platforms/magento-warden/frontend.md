# Magento frontend stack — detect and set up

Detect which stack each **active** frontend theme uses (check the theme chain from `app/design/frontend/*/*/theme.xml` and the store's configured theme in `core_config_data`, path `design/theme/theme_id`). Projects can mix stacks across stores — handle each theme.

## Hyvä (Tailwind CSS + Alpine.js)

**Detect:** `composer.json` requires `hyva-themes/magento2-default-theme` (or another `hyva-themes/*` theme), and/or the theme's parent chain ends in `Hyva/default`; the theme has `web/tailwind/package.json`.

**Set up:**
1. Generate Hyvä config used by Tailwind to find module templates: `bin/magento hyva:config:generate` (creates `app/etc/hyva-themes.json`).
2. In each Hyvä theme's `web/tailwind/`: `npm ci` (or `npm install` if no lock file).
3. Check the Tailwind config exists (`tailwind.config.js` for Tailwind v3-based Hyvä themes; newer Tailwind v4-based themes keep config in their source CSS — check the parent theme to see which applies). If missing, take it from the parent theme (`vendor/hyva-themes/magento2-default-theme/web/tailwind/`) — never write one from scratch.
4. Alpine.js ships with Hyvä (loaded by the theme) — nothing to install; just confirm it loads on the page in Step 6.
5. One initial build: `npm run build` (or `build-prod`, whatever `package.json` defines).

**Commands for the report** (read the exact script names from `package.json`):
- Watch: `cd app/design/frontend/<Vendor>/<theme>/web/tailwind && npm run watch`
- Build: `npm run build`
- After adding modules with Hyvä compat templates: `bin/magento hyva:config:generate`

## Luma / blank-based (LESS + Grunt)

**Detect:** no Hyvä; theme chain ends in `Magento/luma` or `Magento/blank`; theme has `web/css/source/*.less`.

**Set up:**
1. In the project root, if missing, create from Magento's samples: `package.json` ← `package.json.sample`, `Gruntfile.js` ← `Gruntfile.js.sample`, `grunt-config.json` ← `grunt-config.json.sample`. Keep existing files untouched.
2. Register each custom theme in `dev/tools/grunt/configs/local-themes.js` (created from `themes.js` if missing): area `frontend`, name `<Vendor>/<theme>`, locale (from store config, default `en_US`), files `['css/styles-m', 'css/styles-l']`, dsl `less`.
3. `npm ci` / `npm install` in the project root.
4. One initial build: `grunt exec:<theme>` then `grunt less:<theme>`.

**Commands for the report:**
- Watch: `grunt watch` (after `grunt exec:<theme>`)
- Refresh after adding/removing files: `grunt clean:<theme> && grunt exec:<theme> && grunt less:<theme>`

## Other / custom

Any other `package.json` (custom modules, other build tools such as webpack/vite): list it, install dependencies, but don't build — ask the user whether it's part of the frontend workflow.

## Always

- Developer mode (`MAGE_MODE=developer`).
- If static content was deployed before (`pub/static` has full content in developer mode), clear `pub/static/frontend` and `var/view_preprocessed`.
- Note in the report which tool runs where (inside the container vs on the host). Default: inside the container (`warden shell`).
