# Project setup files

Put the files **this specific project** needs to run locally here. `/setup` reads this folder first, uses everything it finds, and creates or asks for whatever is missing.

Nothing in here is committed to git (see `.gitignore`) except this README and `setup-notes.md`.

| Folder | What to put in it | Examples |
|---|---|---|
| `database/` | Database dump(s) | `dump.sql`, `dump.sql.gz`, `.zip` |
| `config/` | Platform config files | Magento: `env.php`, `config.php` |
| `auth/` | Credentials for package repos and registries | `auth.json`, `.npmrc` |
| `media/` | Media / uploads archive (optional) | `media.tar.gz` |
| `extras/` | Anything else, in subfolders | `extras/hyva/`, patches, store-specific files |
| `setup-notes.md` | Your instructions for this project | env name, domain, special steps, known issues |

Any combination is fine — e.g. only a database dump. The platform's requirements file (`skills/setup/platforms/<platform>/requirements.md`) defines, per item, what happens when it's provided vs missing.
