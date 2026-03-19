# Session 4 — Connect to Local DB

**Phase:** 1 | **Estimated time:** 25 min | **Prereqs:** Sessions 1–3 (Homebrew, PostgreSQL 16, DBeaver installed)

## The one concept

“Connecting” to a database means opening a session with the PostgreSQL server so you can run SQL; you can do this from the terminal with `psql` or from DBeaver with a saved connection.

## The problem without it

If you don’t connect, you can’t run any SQL. Wrong host, port, or username will give connection errors; understanding how to connect from both terminal and GUI avoids confusion when we add tables and data.

## Step-by-step build

1. Ensure PostgreSQL is running:

```bash
brew services list | grep postgresql
```

   You should see `started` for `postgresql@16`. If not:

```bash
brew services start postgresql@16
```

2. Connect from the terminal (use your Mac username if different):

```bash
psql -h localhost -p 5432 -U $USER -d postgres
```

   You should see a prompt like `postgres=#`.

3. Run a simple query to prove the connection works:

```sql
SELECT 1 AS one;
```

   Expected: one row, column `one`, value `1`.

4. Create a database for Phase 1 (so we don’t clutter `postgres`):

```sql
CREATE DATABASE rdbms_phase1;
```

5. Connect to the new database. In `psql`, run:

```sql
\c rdbms_phase1
```

   Or exit with `\q` and reconnect:

```bash
psql -h localhost -p 5432 -U $USER -d rdbms_phase1
```

6. In DBeaver, add a second connection (or edit the existing one): same host/port/username, but **Database:** `rdbms_phase1`. Test and finish.

7. In DBeaver, open an SQL script for `rdbms_phase1` and run:

```sql
SELECT current_database();
```

   Result should be `rdbms_phase1`.

## The concept explained

A “connection” is a client session to the server. Each connection has a current database (`postgres` or `rdbms_phase1`). All SQL you run in that session (e.g. `CREATE TABLE`, `SELECT`) runs in that database until you disconnect or change database with `\c` (in `psql`). Host `localhost` and port `5432` are the default; `-U` is the PostgreSQL role (here, your OS user). We use `rdbms_phase1` for all Phase 1 tables and imports so the default `postgres` stays clean.

## Mini project

- **Deliverable:** Two artifacts: (1) Terminal output showing `\c rdbms_phase1` and `SELECT current_database();` (2) DBeaver result for `SELECT current_database();` in `rdbms_phase1`.
- **Time:** ~15 min.
- **Steps:** Create `rdbms_phase1`, connect from `psql` and DBeaver, run the query in both, save screenshots or copy output.

## Check your understanding

1. What does `\c rdbms_phase1` do in `psql`?  
2. What is the default port for PostgreSQL?  
3. Why create a separate database like `rdbms_phase1` instead of using `postgres` for everything?

<details>
<summary>Answers</summary>

1. It switches the current connection to the database named `rdbms_phase1`.  
2. 5432.  
3. To keep the default `postgres` database clean and to isolate Phase 1 tables and data for this curriculum.
</details>

## What's next

Session 5 introduces the first real SQL concept: SELECT, so you can read data from tables (we’ll create a tiny table to query).
