#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DB="${DB:-rdbms_phase2}"
psql -h localhost -U "${PGUSER:-$USER}" -d "$DB" -f "$SCRIPT_DIR/00_create_schema.sql"
psql -h localhost -U "${PGUSER:-$USER}" -d "$DB" -f "$SCRIPT_DIR/01_seed_sales_flat.sql"
echo "Done."
