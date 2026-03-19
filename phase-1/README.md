# Phase 1 — Mac Setup & SQL Foundations

**Total estimated time:** 0–10 hours  
**Goal:** From zero to querying a real flat-file dataset with SQL on your Mac.

## What you'll do

- Install and verify **Homebrew**, **PostgreSQL 16**, and **DBeaver** on macOS.
- Connect to a local PostgreSQL database and run SQL in the terminal and in DBeaver.
- Learn **one concept per session**: SELECT, WHERE, ORDER BY, NULLs, data types, LIMIT, DISTINCT.
- Import **airbnb_listings.csv** into one table, query it raw, and see why flat files get messy.
- **Phase project:** Find the top 10 cheapest available listings in Brooklyn using only SQL.

## Exercise 1 (structured practice)

After Sessions 1–4, you can use the **Exercise 1** folder for structured practice with pre-reads, challenges, solutions, and scripts:

- **Pre-read** — Short concept docs before coding.
- **Challenges** — 8 tasks (SELECT, WHERE, ORDER BY, NULLs, types, LIMIT, DISTINCT, flat-file, Brooklyn capstone, optional aggregates).
- **Solutions** — Reference SQL for each challenge.
- **Scripts** — Schema + dummy data (fruits, products, events, airbnb_sample); run once to set up.

Path: **`phase-1/exercise-1/`**. Start with `exercise-1/README.md`.

## Sessions (in order)

| Session | Concept | Est. time |
|--------|---------|-----------|
| 1 | Install Homebrew | 15 min |
| 2 | Install PostgreSQL 16 | 30 min |
| 3 | Install DBeaver | 20 min |
| 4 | Connect to local DB | 25 min |
| 5 | First SELECT | 45 min |
| 6 | WHERE and ORDER BY | 45 min |
| 7 | NULLs | 40 min |
| 8 | Data types | 45 min |
| 9 | LIMIT and DISTINCT | 40 min |
| 10 | Import flat CSV and query raw | 60 min |

**Phase project:** Top 10 cheapest Brooklyn listings — 60–90 min.

## Datasets

- **airbnb_listings.csv** — NYC Open Data (link and import steps in Session 10).

## Rules for this phase

- **One concept per session.** Do not skip ahead; each session builds on the previous.
- **Project-first.** Run commands and write SQL before reading the theory.
- **macOS only.** All paths and commands use zsh, Homebrew, and PostgreSQL 16.
- **Artifacts.** Every session and the project produce something you keep: a `.sql` file, a screenshot, or a written answer.

## After Phase 1

You will be ready for **Phase 2 — Flat File to Relational Design**, where you split one messy table into many with primary and foreign keys.

---

## Phase 1 Review Checklist

Before moving to Phase 2, you should be able to say “yes” to each of the following.

**Setup**
- [ ] Homebrew is installed and `brew --version` works in the terminal.
- [ ] PostgreSQL 16 is installed via Homebrew and `brew services start postgresql@16` has been run.
- [ ] DBeaver is installed and you can open a new SQL script.
- [ ] You can connect to a PostgreSQL database from both `psql` (terminal) and DBeaver using host `localhost`, port `5432`, and your Mac username.
- [ ] You have created and used the database `rdbms_phase1` for this phase.

**SQL foundations**
- [ ] You can write a `SELECT` that returns all columns (`*`) or specific columns from a table.
- [ ] You can filter rows with `WHERE` using `=`, `<>`, `<`, `>`, `AND`, `OR`.
- [ ] You can sort results with `ORDER BY ... ASC` or `DESC`, and with multiple columns.
- [ ] You know that `= NULL` is wrong and use `IS NULL` / `IS NOT NULL` to test for missing values.
- [ ] You understand that columns have types (e.g. text vs int vs numeric) and why that matters for sorting and math.
- [ ] You can use `LIMIT n` and optionally `OFFSET m` to restrict how many rows are returned.
- [ ] You can use `SELECT DISTINCT column FROM table` to get unique values.

**Data and project**
- [ ] You have imported `airbnb_listings.csv` (or equivalent) into a single table in `rdbms_phase1`.
- [ ] You have run queries on that table and observed redundancy or mess (e.g. repeated neighbourhoods, text price).
- [ ] You have completed the Phase 1 project: a single SQL query (or script) that returns the top 10 cheapest available listings in Brooklyn, and you have saved the `.sql` file and the result.

When all boxes are checked, you’re ready for **Phase 2 — Flat File to Relational Design**.

---

*Sessions are in `phase-1/sessions/`. Do them in order: Session 01 through Session 10, then the Phase 1 Project (`PHASE-1-PROJECT.md`).*
