# Magento review checklist (Phase 6)

## Code

- [ ] No edits in `vendor/` or Magento core
- [ ] Customisation uses plugins / observers / DI / layout / theme overrides as appropriate
- [ ] Template and layout overrides live in the correct theme of the chain
- [ ] No duplicated functionality
- [ ] Config values read through config paths, not hard-coded

## Run and verify (via Warden: `warden env exec -T php-fpm bin/magento <command>`)

- [ ] `setup:upgrade` if modules, `db_schema.xml` or data patches changed
- [ ] `setup:di:compile` if constructors, plugins or `di.xml` changed (in production mode)
- [ ] `cache:flush`
- [ ] Static content / LESS changes visible (clear `pub/static` + `var/view_preprocessed` if needed in developer mode)
- [ ] Page renders without errors; check `var/log/` and the browser console

## Record

- [ ] Commands that must be run on deploy listed in the feature log → Notes for developers
- [ ] Admin configuration needed (config paths, defaults) listed in the feature log
