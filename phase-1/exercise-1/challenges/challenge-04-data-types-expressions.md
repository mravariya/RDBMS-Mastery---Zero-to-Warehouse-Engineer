# Challenge 4 — Data types and expressions

**Tables:** `products`, `events`  
**Goal:** Work with numeric, boolean, and date types; use expressions and simple casting.

## Tasks

1. **Products with a price**  
   From `products`, return `name`, `price`, and `available` for rows where `price` is NOT NULL. Order by `price` ascending.

2. **Available products only**  
   From `products`, return `id`, `name`, and `price` where `available` is true.

3. **Events in the future (or past)**  
   From `events`, return `title` and `happened_on` for rows where `happened_on` is on or after `'2024-02-01'`. Order by `happened_on` ascending.

4. **Price in cents (expression)**  
   From `products`, return `name`, `price` (as is), and a new column `price_cents` = `price * 100` (only for rows where `price` is not NULL). Use a numeric expression; you can cast with `::int` if you want integer cents.

5. **Active events only**  
   From `events`, return all columns for rows where `is_active` is true. Order by `happened_on` descending.

## Hints

- Booleans: `WHERE available = true` or `WHERE available`.
- Dates: compare with `'2024-02-01'` (ISO format).
- For (4), `price * 100` gives numeric result; NULL * 100 is NULL.

## Deliverable

A `.sql` file with the five queries. Run and check row counts (e.g. 4 products with non-NULL price, 3 active events if seed data unchanged).

## Solution

See [../solutions/solution-04-data-types-expressions.sql](../solutions/solution-04-data-types-expressions.sql).
