# Challenge 3 — NULLs and filters

**Table:** `fruits`  
**Goal:** Use IS NULL and IS NOT NULL correctly; see why `= NULL` is wrong.

## Tasks

1. **Find missing price**  
   Return all columns for rows where `price_cents` is NULL. (There should be one such row in the seed data.)

2. **Find known prices**  
   Return `name` and `price_cents` for rows where `price_cents` is NOT NULL, ordered by `price_cents` ascending.

3. **Wrong way (for learning)**  
   Run: `SELECT * FROM fruits WHERE price_cents = NULL;`  
   Note how many rows you get. In a comment in your script, write one sentence explaining why this returns no rows.

4. **Filter and sort with NULLs**  
   Return `name`, `color`, `price_cents` for all fruits that have a known price, sorted by price descending. (So NULLs are excluded.)

## Hints

- Always use `IS NULL` and `IS NOT NULL` for missing values; never `= NULL`.
- Combining: `WHERE price_cents IS NOT NULL ORDER BY price_cents DESC`.

## Deliverable

A `.sql` file with the queries and a short comment for (3). Confirm (1) returns 1 row and (2) returns 9 rows.

## Solution

See [../solutions/solution-03-nulls-and-filters.sql](../solutions/solution-03-nulls-and-filters.sql).
