# Scripts — Schema and dummy data

Run these **in order** to create the Exercise 1 database objects and load dummy data.

## Order

| # | Script | Purpose |
|---|--------|--------|
| 0 | `00_create_schema.sql` | Drops and recreates all Exercise 1 tables (safe to re-run) |
| 1 | `01_seed_fruits.sql` | Inserts rows into `fruits` |
| 2 | `02_seed_products.sql` | Inserts rows into `products` |
| 3 | `03_seed_events.sql` | Inserts rows into `events` |
| 4 | `04_seed_airbnb_sample.sql` | Inserts rows into `airbnb_sample` (flat Brooklyn-style data) |
| 5 | `05_verify_data.sql` | Optional: list tables and row counts to verify setup |

## Run from terminal (macOS / zsh)

Make sure you're in the `scripts/` folder and connected to `rdbms_phase1`:

```bash
cd "/Users/mahesh/Downloads/RDBMS Mastery - Zero to Warehouse Engineer/phase-1/exercise-1/scripts"

psql -h localhost -U $USER -d rdbms_phase1 -f 00_create_schema.sql
psql -h localhost -U $USER -d rdbms_phase1 -f 01_seed_fruits.sql
psql -h localhost -U $USER -d rdbms_phase1 -f 02_seed_products.sql
psql -h localhost -U $USER -d rdbms_phase1 -f 03_seed_events.sql
psql -h localhost -U $USER -d rdbms_phase1 -f 04_seed_airbnb_sample.sql
```

Or run everything at once:

```bash
./run_all_seeds.sh
```

(If you get "Permission denied", run `chmod +x run_all_seeds.sh` first.)

## Run from DBeaver

Open each `.sql` file in the SQL Editor, select the database connection for `rdbms_phase1`, and execute (Cmd+Enter). Run in the order 00 → 01 → 02 → 03 → 04.

## Resetting data

Re-run `00_create_schema.sql` then 01–04 to drop tables and reload fresh data. All challenges and solutions assume this schema and data.
