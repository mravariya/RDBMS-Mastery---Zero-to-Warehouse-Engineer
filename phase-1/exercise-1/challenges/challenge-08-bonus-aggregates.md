# Challenge 8 — Bonus: aggregates (preview)

**Tables:** `fruits`, `airbnb_sample`  
**Goal:** Try simple aggregates (COUNT, MIN, MAX) as a preview of Phase 4. Optional.

## Tasks

1. **Count rows**  
   Return the total number of rows in `fruits`. Use `SELECT COUNT(*) FROM fruits;`

2. **Count non-NULL prices**  
   Return the number of rows in `fruits` where `price_cents` is not NULL. Use `COUNT(price_cents)` or `COUNT(*)` with a WHERE clause.

3. **Min and max price**  
   Return one row with two columns: `min_price` and `max_price`, the minimum and maximum `price_cents` in `fruits` (NULLs are ignored by MIN/MAX).

4. **Count by neighbourhood**  
   From `airbnb_sample`, return two columns: `neighbourhood` and `listing_count` (number of rows per neighbourhood). You’ll need `GROUP BY neighbourhood`. Order by `listing_count` descending.

## Hints

- `COUNT(*)` counts rows; `COUNT(column)` counts non-NULL values in that column.
- `GROUP BY neighbourhood` means “one row per distinct neighbourhood”; then use `COUNT(*)` to get how many rows in each group.

## Deliverable

A `.sql` file with the four queries. (4) is a small step beyond “foundations” and leads into Phase 4 (GROUP BY, aggregations).

## Solution

See [../solutions/solution-08-bonus-aggregates.sql](../solutions/solution-08-bonus-aggregates.sql).
