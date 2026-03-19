# PostgreSQL basics

**Pre-read for Exercise 1**

## Connect from the terminal

```bash
psql -h localhost -p 5432 -U $USER -d rdbms_phase1
```

- **Host:** `localhost` (database on your Mac)
- **Port:** `5432` (default for PostgreSQL)
- **User:** your Mac username (no password for local trust auth)
- **Database:** `rdbms_phase1` (created in Phase 1 Session 4)

## Run a query

Type SQL and end with a semicolon, then Enter:

```sql
SELECT 1 + 1;
```

Result: one row, one column, value `2`.

## Useful `psql` commands (no semicolon)

- `\dt` — list tables in the current database
- `\d table_name` — describe columns of `table_name`
- `\c rdbms_phase1` — switch to database `rdbms_phase1`
- `\q` — quit

## Run SQL from a file

```bash
psql -h localhost -U $USER -d rdbms_phase1 -f path/to/file.sql
```

## DBeaver

Create a connection with Host `localhost`, Port `5432`, Database `rdbms_phase1`, Username = your Mac user. Open **SQL Editor → New SQL Script**, write SQL, then run (Ctrl+Enter / Cmd+Enter). Same SQL as in `psql`; only the interface changes.
