# Session 3 — Install DBeaver

**Phase:** 1 | **Estimated time:** 20 min | **Prereqs:** Session 2 (PostgreSQL 16 installed and running)

## The one concept

DBeaver is a free, cross-platform database client that lets you run SQL, browse tables, and import CSVs with a GUI — useful for exploring data and running the same SQL you write in the terminal.

## The problem without it

You can do everything in `psql`, but viewing many rows, editing queries, and importing CSVs are easier in a GUI. DBeaver also helps when we draw ER diagrams and manage multiple connections in later phases.

## Step-by-step build

1. Install DBeaver Community Edition via Homebrew:

```bash
brew install --cask dbeaver-community
```

2. Open DBeaver (from Applications or Spotlight: “DBeaver”).

3. If prompted to create a sample database or project, you can skip or create an empty project.

4. Create a new PostgreSQL connection:
   - Click **New Database Connection** (plug icon) or **Database → New Database Connection**.
   - Choose **PostgreSQL** → Next.
   - **Host:** `localhost`
   - **Port:** `5432`
   - **Database:** `postgres`
   - **Username:** your Mac username (e.g. `mahesh`). Leave password blank for local trust auth.
   - Click **Test Connection**. If it asks for a driver, allow download.
   - You should see “Connected”. Click **Finish**.

5. In the Database Navigator, expand **postgres → Schemas → public**. You won’t see custom tables yet; that’s expected.

6. Open an SQL editor: right-click **postgres** → **SQL Editor → New SQL Script**, or **SQL Editor → New SQL Script** and ensure the connection is postgres. Run:

```sql
SELECT current_database(), current_user;
```

   You should see one row: `postgres` and your username.

## The concept explained

DBeaver talks to PostgreSQL over the same protocol as `psql` (TCP port 5432 by default). It uses the same credentials: host, port, database, username. No password is required when PostgreSQL is configured for “trust” for local connections (default with Homebrew). DBeaver’s SQL editor sends your script to the server and displays result sets in a grid; you can export to CSV and use the Data tab to import from CSV later.

## Mini project

- **Deliverable:** A screenshot of DBeaver showing the result of `SELECT current_database(), current_user;` in the SQL editor.
- **Time:** ~10 min.
- **Steps:** Create the connection, open a new SQL script, run the query, capture the result.

## Check your understanding

1. What is DBeaver used for in this curriculum?  
2. Which port does PostgreSQL use by default?  
3. Why might we leave the password blank when connecting to a local PostgreSQL on macOS?

<details>
<summary>Answers</summary>

1. As a GUI client to run SQL, browse tables, and import CSVs (and later ER diagrams and multiple connections).  
2. 5432.  
3. Homebrew’s default PostgreSQL config uses “trust” authentication for local connections, so the server doesn’t require a password for the Mac user.
</details>

## What's next

Session 4 reinforces the connection from both the terminal and DBeaver and introduces creating a database and running a minimal query so you’re ready for SELECT in Session 5.
