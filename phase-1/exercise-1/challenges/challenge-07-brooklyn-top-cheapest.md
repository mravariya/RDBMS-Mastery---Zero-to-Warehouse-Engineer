# Challenge 7 — Brooklyn top 10 cheapest (capstone)

**Table:** `airbnb_sample`  
**Goal:** Produce the top 10 cheapest **available** listings in **Brooklyn** using only SQL. Price is stored as text, so you must convert to number for correct ordering.

## Tasks

1. **Filter and convert price**  
   Write a query that returns `name`, `neighbourhood`, `room_type`, `price`, and `availability_365` for rows where:
   - `neighbourhood` = `'Brooklyn'`
   - `availability_365` > 0
   - `price` is not NULL and not empty.

   Add a computed column `price_num` that converts `price` to a number. In PostgreSQL you can use:
   - `NULLIF(TRIM(price), '')::numeric` if `price` has no symbols, or
   - `REGEXP_REPLACE(price, '[^0-9.]', '', 'g')::numeric` to strip non-numeric characters first (then filter out rows where this would be empty or invalid).

2. **Top 10 cheapest**  
   Using the same filters (Brooklyn, available, valid price), order by the numeric price ascending and return only the first 10 rows. Return columns: `name`, `neighbourhood`, `room_type`, `price`, `availability_365`. Use a subquery or CTE to compute `price_num` and then ORDER BY that and LIMIT 10.

## Hints

- Our seed data has `price` as plain digits (e.g. `'85'`, `'150'`). So `TRIM(price)::numeric` or `NULLIF(TRIM(price), '')::numeric` works. For real CSVs with `$` or commas, use REGEXP_REPLACE.
- Example structure:  
  `SELECT name, neighbourhood, room_type, price, availability_365 FROM ( SELECT *, NULLIF(TRIM(price),'')::numeric AS price_num FROM airbnb_sample WHERE ... ) sub WHERE price_num IS NOT NULL ORDER BY price_num ASC LIMIT 10;`

## Deliverable

A single `.sql` file that runs in `rdbms_phase1` and returns exactly 10 rows (or fewer if there aren’t 10 available Brooklyn listings): the cheapest available Brooklyn listings with the columns above.

## Solution

See [../solutions/solution-07-brooklyn-top-cheapest.sql](../solutions/solution-07-brooklyn-top-cheapest.sql).
