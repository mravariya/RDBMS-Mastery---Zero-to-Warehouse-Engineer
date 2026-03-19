# Challenge 5 — LIMIT and DISTINCT

**Tables:** `fruits`, `products`  
**Goal:** Use LIMIT, OFFSET, and DISTINCT to shape the result set.

## Tasks

1. **First 3 fruits**  
   Return all columns from `fruits`, but only the first 3 rows. (Order by `name` so the result is deterministic: ORDER BY name LIMIT 3.)

2. **Single cheapest fruit**  
   Return one row: the fruit with the smallest non-NULL `price_cents`. Use WHERE to exclude NULLs, ORDER BY price_cents ASC, LIMIT 1.

3. **Second and third cheapest**  
   Same as “cheapest” but skip the first row and take the next two: ORDER BY price_cents ASC LIMIT 2 OFFSET 1 (and exclude NULLs).

4. **Distinct colors**  
   Return all distinct values of `color` from `fruits`, sorted by `color` ascending.

5. **Distinct (color, price) pairs**  
   Return distinct combinations of `color` and `price_cents` from `fruits` where `price_cents` is not NULL. Order by `color`, then `price_cents`.

## Hints

- “First 3” and “cheapest” require ORDER BY so “first” is well-defined.
- OFFSET 1 skips 1 row; LIMIT 2 takes the next 2.
- DISTINCT applies to the whole row (or the columns you select).

## Deliverable

A `.sql` file with the five queries. (1) should have 3 rows; (2) one row; (3) two rows; (4) several distinct colors; (5) several distinct (color, price_cents) pairs.

## Solution

See [../solutions/solution-05-limit-distinct.sql](../solutions/solution-05-limit-distinct.sql).
