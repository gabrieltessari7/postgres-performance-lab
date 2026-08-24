#!/usr/bin/env bash
set -euo pipefail

FILE="${1:-}"
if [[ -z "$FILE" ]]; then
  echo "Usage: ./scripts/restore.sh backups/file.dump"
  exit 1
fi

cat "$FILE" | docker exec -i postgres-performance-lab   pg_restore -U postgres -d ecommerce --clean --if-exists

echo "Restore completed."
