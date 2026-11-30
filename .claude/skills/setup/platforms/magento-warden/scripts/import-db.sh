#!/usr/bin/env bash
# Import a database dump into the current Warden environment.
# Usage: import-db.sh <dump.sql|dump.sql.gz|dump.zip>
# - strips DEFINER clauses (common cause of import errors from production dumps)
# - shows progress if `pv` is installed
set -euo pipefail

DUMP="${1:?Usage: import-db.sh <dump file>}"
[ -f "$DUMP" ] || { echo "Dump not found: $DUMP" >&2; exit 1; }

case "$DUMP" in
  *.sql.gz|*.gz) READ=(gunzip -c "$DUMP") ;;
  *.zip)         READ=(unzip -p "$DUMP") ;;
  *.sql)         READ=(cat "$DUMP") ;;
  *) echo "Unsupported dump format: $DUMP" >&2; exit 1 ;;
esac

if command -v pv >/dev/null 2>&1 && [[ "$DUMP" == *.sql ]]; then
  READ=(pv "$DUMP")
fi

echo "Importing $DUMP …"
"${READ[@]}" \
  | sed -E 's/DEFINER=`[^`]+`@`[^`]+`//g; s/DEFINER=[^ ]+@[^ ]+ //g' \
  | warden db import
echo "Import finished."
