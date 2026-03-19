# Session 2 — Install PostgreSQL 16

**Phase:** 1 | **Estimated time:** 30 min | **Prereqs:** Session 1 (Homebrew installed)

## The one concept

PostgreSQL is the RDBMS we use for the whole curriculum; installing version 16 via Homebrew gives you a local server and the `psql` command-line client so you can run SQL.

## The problem without it

Without PostgreSQL you have nowhere to run SQL. Spreadsheets can’t enforce relationships or handle millions of rows; we need a real database server that speaks SQL and supports transactions, indexes, and multiple users.

## Step-by-step build

1. Install PostgreSQL 16:

```bash
brew install postgresql@16
```

2. Add PostgreSQL to your PATH so the shell finds `psql` and `pg_restore`. Add this line to `~/.zshrc` (create the file if it doesn’t exist):

```bash
echo 'export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"' >> ~/.zshrc
```

   On Intel Macs, use:

```bash
echo 'export PATH="/usr/local/opt/postgresql@16/bin:$PATH"' >> ~/.zshrc
```

3. Reload your shell:

```bash
source ~/.zshrc
```

4. Start the PostgreSQL service (so the server runs in the background):

```bash
brew services start postgresql@16
```

5. Create the default database and superuser (often your Mac username). If the service didn’t create a database cluster, run:

```bash
/opt/homebrew/opt/postgresql@16/bin/initdb -D /opt/homebrew/var/postgresql@16
```

   (On Intel: `/usr/local/opt/postgresql@16/bin/initdb -D /usr/local/var/postgresql@16`.) Only run this if `brew services start` failed or you see “database files are not initialized”.

6. Verify: connect with the default superuser (replace `$USER` with your Mac username if needed):

```bash
psql -d postgres -U $USER -h localhost
```

   You should see a prompt like `postgres=#`. Type `\q` and Enter to quit.

7. Check version:

```bash
psql -d postgres -U $USER -h localhost -c "SELECT version();"
```

   Output should include “PostgreSQL 16”.

## The concept explained

PostgreSQL runs as a background service. Data is stored under `/opt/homebrew/var/postgresql@16` (or `/usr/local/var/postgresql@16` on Intel). The `postgres` database is created by default. Your Mac user is trusted as a superuser when connecting via local socket or localhost, so we don’t need a password for local development. In later phases we’ll create roles and passwords. For now, `psql -d postgres -U $USER -h localhost` is how you (and DBeaver) will connect.

## Mini project

- **Deliverable:** A `.sql` file or screenshot showing the output of `SELECT version();` from `psql`.
- **Time:** ~10 min.
- **Steps:** Connect with `psql -d postgres -U $USER -h localhost`, run `SELECT version();`, save the output or screenshot, then `\q`.

## Check your understanding

1. What is the default database name after a fresh PostgreSQL install?  
2. Which command starts the PostgreSQL server in the background on macOS with Homebrew?  
3. If `psql` is not found, what did you probably forget to do?

<details>
<summary>Answers</summary>

1. `postgres`.  
2. `brew services start postgresql@16`.  
3. Add the PostgreSQL bin directory to PATH in `~/.zshrc` and run `source ~/.zshrc` (or open a new terminal).
</details>

## What's next

Session 3 installs DBeaver, a GUI client you’ll use to run SQL and import CSVs alongside the terminal.
