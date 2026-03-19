# Challenge 2 — WHERE and ORDER BY

**Table:** `fruits`  
**Goal:** Filter rows with WHERE and control order with ORDER BY.

## Tasks

1. **Filter by color**  
   Return all columns for rows where `color` is `'red'`.

2. **Filter with AND**  
   Return all columns for rows where `color` is `'yellow'` and `price_cents` is less than 35.

3. **Filter with OR**  
   Return `name` and `color` for rows where `color` is either `'red'` or `'yellow'`.

4. **Sort ascending**  
   Return all columns from `fruits` sorted by `price_cents` ascending (cheapest first). Exclude rows where `price_cents` is NULL so the sort is clear.

5. **Sort descending, then by name**  
   Return `name`, `color`, `price_cents` sorted by `price_cents` descending; for rows with the same price, sort by `name` ascending.

## Hints

- Use `WHERE ... IS NOT NULL` when you want to exclude NULLs from a sort.
- Multiple sort keys: `ORDER BY price_cents DESC, name ASC`.

## Deliverable

A `.sql` file with the five queries. Check that (4) has 9 rows (one row has NULL price) and the order makes sense.

## Solution

See [../solutions/solution-02-where-order-by.sql](../solutions/solution-02-where-order-by.sql).
