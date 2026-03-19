# NULLs and data types

**Pre-read for Exercise 1**

## NULL

- **NULL** = “unknown” or “missing” value. It is not zero, not empty string, not false.
- **Wrong:** `WHERE price_cents = NULL` — this returns no rows, because `= NULL` evaluates to NULL (unknown), not true.
- **Right:** `WHERE price_cents IS NULL` and `WHERE price_cents IS NOT NULL`.
- In expressions, NULL “contaminates”: `NULL + 1` is NULL. So when you filter or sort, think about whether the column can be NULL.

## Data types (for Exercise 1)

| Type | Use |
|------|-----|
| `text` | Any string |
| `int` | Whole numbers |
| `numeric(10,2)` | Decimal numbers (e.g. prices) |
| `boolean` | true / false |
| `date` | Date only (e.g. '2024-01-15') |

- Storing numbers as **text** causes wrong sort order (“100” before “50”) and can break math. Use numeric types for prices and counts.
- **Casting:** `some_column::int` or `some_column::numeric` converts when the value is valid; otherwise you get an error.
