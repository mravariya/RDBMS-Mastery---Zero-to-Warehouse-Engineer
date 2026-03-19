# RDBMS Mastery — Exercises index

Every exercise uses the **same structure**:

- **pre-read/** — Concepts to read before starting  
- **README.md** — How to use the exercise  
- **challenges/** — Ordered tasks with deliverables  
- **solutions/** — Reference solutions (try challenges first)  
- **scripts/** — Schema + dummy data (run to set up)  
- **supporting/** — Schema reference, cheat sheet, glossary  
- **my-solutions/** — Your own answers  

---

## By phase

| # | Exercise | Phase | Path | Focus |
|---|----------|-------|------|--------|
| 1 | Exercise 1 | Phase 1 — Mac setup & SQL foundations | `phase-1/exercise-1/` | SELECT, WHERE, ORDER BY, NULLs, types, LIMIT, DISTINCT, flat CSV |
| 2 | Exercise 2 | Phase 2 — Flat file to relational design | `phase-2/exercise-2/` | Redundancy, PKs, FKs, ER diagrams, decompose 1 table → 3+, referential integrity |
| 3 | Exercise 3 | Phase 3 — Normalization 1NF–BCNF | `phase-3/exercise-3/` | 1NF, 2NF, 3NF, BCNF, anomalies, when to denormalize |
| 4 | Exercise 4 | Phase 4 — Joins, aggregations, CTEs, windows | `phase-4/exercise-4/` | JOINs, GROUP BY, HAVING, subqueries, CTEs, window functions |
| 5 | Exercise 5 | Phase 5 — Transactions, ACID, constraints | `phase-5/exercise-5/` | BEGIN/COMMIT/ROLLBACK, isolation, CHECK/UNIQUE, deadlocks |
| 6 | Exercise 6 | Phase 6 — Indexes, EXPLAIN, optimization | `phase-6/exercise-6/` | B-tree index, EXPLAIN ANALYZE, slow query → &lt;200ms |
| 7 | Exercise 7 | Phase 7 — Database administration | `phase-7/exercise-7/` | Roles, GRANT/REVOKE, backup/restore, migrations, PgBouncer |
| 8 | Exercise 8 | Phase 8 — Data warehousing & cloud | `phase-8/exercise-8/` | Star schema, BigQuery, ROLLUP/CUBE, dbt, pipeline |

---

## Suggested order

Do exercises in order **1 → 8**. Each assumes the previous phase’s concepts and database (or a new DB per phase as noted in the exercise README).

---

## Reusing the structure (e.g. up to 100+ exercises)

Every exercise uses the **same layout**: `pre-read/`, `README.md`, `challenges/`, `solutions/`, `scripts/`, `supporting/`, `my-solutions/`. To add more exercises (e.g. exercise-9 through exercise-100):

1. Copy any existing `exercise-N` folder (e.g. `phase-1/exercise-1` or `phase-4/exercise-4`).
2. Rename to the new number (e.g. `exercise-9`) and place under the right phase (or a new `phase-N` folder).
3. Replace the content inside: pre-read docs, challenge descriptions, solution SQL, and scripts for the new topic.
4. Update this index with the new row.

You can add multiple exercises per phase (e.g. `phase-1/exercise-1`, `phase-1/exercise-2`, …) or keep one exercise per phase as done here. The structure scales to 100+ exercises by repeating this pattern.
