# Session 7 — NULLs

**Phase:** 1 | **Estimated time:** 40 min | **Prereqs:** Session 6 (WHERE and ORDER BY)

## The one concept

NULL means “unknown” or “missing” value. It is not zero, not empty string, and not false; comparisons with NULL yield NULL (unknown), so you must use IS NULL and IS NOT NULL to test for it.

## The problem without it

If you filter with `WHERE price_cents = 30`, rows where `price_cents` is NULL are excluded — but so are rows where the price is unknown. If you assume “no value” is the same as zero, you’ll misaggregate or misreport. NULL propagates in expressions: `NULL + 1` is NULL, so you need to know how to detect and handle NULLs.

## Step-by-step build

1. Add a row with a NULL (missing price):

```sql
INSERT INTO fruits (name, color, price_cents) VALUES ('mango', 'orange', NULL);
```

2. Select all rows and notice mango has nothing in `price_cents`:

```sql
SELECT * FROM fruits;
```

3. Try the wrong way to find “missing price” (this returns zero rows):

```sql
SELECT * FROM fruits WHERE price_cents = NULL;
```

   Explanation: `= NULL` evaluates to NULL (unknown), not true, so no row passes the filter.

4. Correct way: use IS NULL and IS NOT NULL:

```sql
SELECT * FROM fruits WHERE price_cents IS NULL;
SELECT * FROM fruits WHERE price_cents IS NOT NULL;
```

5. See NULL in expressions (run in `psql` or DBeaver):

```sql
SELECT name, price_cents, price_cents + 10 AS plus_10 FROM fruits;
```

   Rows with NULL `price_cents` show NULL in `plus_10`.

6. Exclude NULLs when you want “only rows with a known price”:

```sql
SELECT * FROM fruits WHERE price_cents IS NOT NULL ORDER BY price_cents DESC;
```

## The concept explained

In SQL, NULL means the value is unknown or inapplicable. So `NULL = NULL` is not true (it’s NULL); you must use `IS NULL` / `IS NOT NULL`. In arithmetic and most functions, NULL “contaminates” the result: NULL + 1, NULL || 'x', and AVG over a set that includes NULLs (depending on aggregate) behave in defined ways — often ignoring NULLs for aggregates. For filtering, always consider: “could this column be NULL?” and use IS NULL / IS NOT NULL when you care about missing data.

## Mini project

- **Deliverable:** `phase-1/sql/07_nulls.sql` with: (1) one INSERT that adds a fruit with NULL color, (2) a SELECT that lists all fruits with a missing price, (3) a SELECT that lists all fruits with a known price, ordered by price ascending.
- **Time:** 20–30 min.
- **Scaffold:** Use the existing `fruits` table. After the INSERT, write the two SELECTs and run them; note how many rows each returns.

## Check your understanding

1. Why does `WHERE price_cents = NULL` return no rows?  
2. How do you correctly select rows where a column has a missing value?  
3. What is the result of `SELECT 1 + NULL;` in PostgreSQL?

<details>
<summary>Answers</summary>

1. Because `= NULL` evaluates to NULL (unknown), not true; WHERE keeps only rows where the condition is true.  
2. Use `WHERE column_name IS NULL`. To exclude missing values use `WHERE column_name IS NOT NULL`.  
3. NULL. Any arithmetic (or most operations) with NULL yields NULL.
</details>

## What's next

Session 8 covers data types: why types matter and how PostgreSQL types (text, integer, numeric, date, boolean) affect storage and comparisons so your columns match real data.
