# Exercise 6 — Indexes & EXPLAIN (Phase 6)

**Estimated time:** 3–5 hours  
**Prerequisites:** Phases 1–5.

## How to use

1. **Pre-read** — How B-tree works, CREATE INDEX, EXPLAIN/EXPLAIN ANALYZE.
2. **Scripts** — `scripts/` create `rdbms_phase6` with a large table (or use generated 2M-row table for “slow query”).
3. **Challenges** — Run slow query, capture EXPLAIN; add index; get &lt;200ms.
4. **Solutions** — `solutions/`.
5. **Supporting** — `supporting/`.

## Database

**`rdbms_phase6`**. Table with many rows; goal: identify slow query, add right index, show EXPLAIN before/after.
