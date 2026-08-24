#!/usr/bin/env bash
set -euo pipefail

mkdir -p backups
docker exec postgres-performance-lab pg_dump   -U postgres   -d ecommerce   -Fc   > "backups/ecommerce_$(date +%Y%m%d_%H%M%S).dump"

echo "Backup created in backups/"
