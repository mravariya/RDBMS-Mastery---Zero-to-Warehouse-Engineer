# Challenge 1 — SELECT basics

**Table:** `fruits`  
**Goal:** Get comfortable with SELECT: all columns, specific columns, and a simple expression.

## Tasks

1. **All columns**  
   Write a query that returns every column and every row from `fruits`.

2. **Two columns**  
   Write a query that returns only `name` and `price_cents` from `fruits`.

3. **Expression and alias**  
   Write a query that returns `name`, `price_cents`, and a new column `price_dollars` equal to `price_cents / 100.0`. Use `AS price_dollars` for the alias.

4. **Constant column**  
   Write a query that returns `name` and a constant column called `category` with the value `'produce'` for every row.

## Hints

- Table name is `fruits`; columns are `name`, `color`, `price_cents`.
- For (3), only divide — no need to filter. Rows with NULL `price_cents` will show NULL in `price_dollars` (that’s OK).
- For (4), use a literal in single quotes and give it an alias: `'produce' AS category`.

## Deliverable

A `.sql` file with four queries (or one file with all four). Run them and confirm the result row counts and column names.

## Solution

See [../solutions/solution-01-select-basics.sql](../solutions/solution-01-select-basics.sql).
