# LIMIT and DISTINCT

**Pre-read for Exercise 1**

## LIMIT

- **Limit how many rows are returned:** `SELECT * FROM fruits LIMIT 5;`
- Often used with ORDER BY: “top 10 cheapest” = `ORDER BY price_cents ASC LIMIT 10`.
- **OFFSET:** skip rows, then take the next N. Example: “second page of 5” = `LIMIT 5 OFFSET 5`.

Without ORDER BY, LIMIT still returns at most N rows, but **which** rows is not defined — so always use ORDER BY when you care about “first” or “top”.

## DISTINCT

- **Remove duplicate rows** from the result: `SELECT DISTINCT color FROM fruits;`
- **DISTINCT on multiple columns:** unique combinations of (col1, col2): `SELECT DISTINCT color, price_cents FROM fruits;`

DISTINCT applies to the full row (or to the columns you select). It doesn’t change the table; it only shapes the result set.
