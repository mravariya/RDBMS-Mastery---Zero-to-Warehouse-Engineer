# Glossary — Exercise 1

**Alias** — A name you give to a column or expression in the result (e.g. `SELECT price_cents / 100.0 AS price_dollars`).

**CAST** — Converting a value from one type to another (e.g. `price::numeric`). In PostgreSQL, `value::type` is shorthand for `CAST(value AS type)`.

**Column** — One attribute in a table (e.g. `name`, `price_cents`). Has a **data type**.

**DISTINCT** — Removes duplicate rows from the result of a query.

**Flat file / flat table** — A single table with one row per record, often with repeated values (e.g. same neighbourhood in many rows). No separate “related” tables.

**LIMIT** — Caps how many rows the query returns (e.g. `LIMIT 10`).

**NULL** — Represents “unknown” or “missing” value. Not zero, not empty string. Use `IS NULL` and `IS NOT NULL` to test.

**OFFSET** — Skips that many rows before returning rows (used with LIMIT for pagination).

**ORDER BY** — Sorts the result set by one or more columns (ASC or DESC). Without it, row order is not guaranteed.

**Query** — A SQL statement that reads data (usually a SELECT). Often used to mean “the whole SELECT statement.”

**Result set** — The rows and columns returned by a query.

**Row** — One record in a table (one horizontal line of values).

**SELECT** — The SQL keyword that starts a query. You specify columns (or `*`) and the table(s).

**Table** — A named collection of rows and columns in the database (e.g. `fruits`, `airbnb_sample`).

**WHERE** — Filters which rows are returned; only rows where the condition is true are included.
