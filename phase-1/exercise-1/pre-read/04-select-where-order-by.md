# SELECT, WHERE, ORDER BY

**Pre-read for Exercise 1**

## SELECT

- **Get all columns:** `SELECT * FROM table_name;`
- **Get specific columns:** `SELECT col1, col2 FROM table_name;`
- **Rename a column in the result:** `SELECT price AS price_dollars FROM table_name;`
- **Expressions:** `SELECT name, price_cents / 100.0 AS price_dollars FROM fruits;`

SELECT only **reads** data; it does not change the table.

## WHERE

- **Filter rows:** only rows where the condition is true are returned.
- Examples:
  - `WHERE color = 'red'`
  - `WHERE price_cents >= 50`
  - `WHERE color = 'red' AND price_cents < 100`
  - `WHERE name = 'apple' OR name = 'banana'`

Comparison operators: `=`, `<>`, `<`, `>`, `<=`, `>=`.

## ORDER BY

- **Sort the result:** `ORDER BY column_name ASC` (ascending) or `ORDER BY column_name DESC` (descending).
- **Multiple columns:** `ORDER BY color ASC, price_cents DESC` (sort by color, then by price within each color).
- Without ORDER BY, the order of rows is **not guaranteed**.

## Logical order

The database conceptually: (1) takes the table(s), (2) applies WHERE, (3) computes the SELECT list, (4) applies ORDER BY. So you can’t use a SELECT alias in WHERE (it doesn’t exist yet), but you can in ORDER BY.
