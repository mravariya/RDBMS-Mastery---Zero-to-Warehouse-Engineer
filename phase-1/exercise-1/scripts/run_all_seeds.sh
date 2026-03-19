#!/usr/bin/env bash
# Run all Exercise 1 schema and seed scripts in order.
# Usage: ./run_all_seeds.sh
# Requires: psql, and rdbms_phase1 database must exist.

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DB="${DB:-rdbms_phase1}"
USER="${PGUSER:-$USER}"
HOST="${PGHOST:-localhost}"

echo "Using database: $DB, user: $USER, host: $HOST"
echo "Running from: $SCRIPT_DIR"

for f in 00_create_schema.sql 01_seed_fruits.sql 02_seed_products.sql 03_seed_events.sql 04_seed_airbnb_sample.sql; do
  echo "--- $f ---"
  psql -h "$HOST" -U "$USER" -d "$DB" -f "$SCRIPT_DIR/$f"
done

echo "Done. All tables created and seeded."
