# Magento architecture rules

## You MUST always

1. Respect Magento architecture: modules, plugins, observers, dependency injection (`di.xml`), service contracts.
2. Respect theme inheritance: identify the full parent → child theme chain before changing templates, layouts or styles, and override in the correct theme.

## You must NEVER

- override or edit Magento core (`vendor/magento`) unless absolutely necessary — and then only via plugin/preference, with the reason in the decisions log
- edit third-party modules in `vendor/` — extend them via plugins, preferences, layout or theme overrides
- use preferences where a plugin is enough

## Inspection checklist (Phase 2)

Before planning, check:

- `app/code` modules
- `app/design` themes and the theme chain
- layout XML overrides
- UI components
- plugins and observers (`di.xml`, `events.xml`)
- service contracts and existing repositories
- relevant config in `app/etc/config.php` and admin config paths (`system.xml`)

If similar functionality exists → reuse it.
