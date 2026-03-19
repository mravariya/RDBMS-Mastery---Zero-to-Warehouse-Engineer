# Session 9 — LIMIT and DISTINCT

**Phase:** 1 | **Estimated time:** 40 min | **Prereqs:** Session 8 (Data types)

## The one concept

LIMIT caps how many rows the query returns; DISTINCT removes duplicate rows from the result. Both only affect the result set, not the stored data.

## The problem without it

Without LIMIT, “give me the top 10 cheapest” would return the whole table and you’d have to ignore the rest. Without DISTINCT, “list all unique neighborhoods” would repeat the same neighborhood for every listing. LIMIT and DISTINCT shape the answer set you get back.

## Step-by-step build

1. Using the `fruits` table (or any table with several rows), get only the first 2 rows (order is undefined unless you add ORDER BY):

```sql
SELECT * FROM fruits LIMIT 2;
```

2. “Top 2 cheapest” = order by price then limit:

```sql
SELECT * FROM fruits WHERE price_cents IS NOT NULL ORDER BY price_cents ASC LIMIT 2;
```

3. LIMIT with OFFSET (skip the first N rows, then take the next M):

```sql
SELECT * FROM fruits ORDER BY name LIMIT 2 OFFSET 1;
```

   You get the 2nd and 3rd row by name order. Useful for simple “pagination.”

4. DISTINCT: suppose you have duplicate colors in `fruits`. List each color once:

```sql
SELECT DISTINCT color FROM fruits ORDER BY color;
```

5. DISTINCT on multiple columns (unique combinations):

```sql
SELECT DISTINCT color, price_cents FROM fruits ORDER BY color, price_cents;
```

6. Combine: “three most expensive distinct prices” (conceptually — you’d typically order by price DESC and take distinct prices, then limit; for a clean demo just use):

```sql
SELECT DISTINCT price_cents FROM fruits WHERE price_cents IS NOT NULL ORDER BY price_cents DESC LIMIT 3;
```

## The concept explained

LIMIT N returns at most N rows; OFFSET M skips M rows first. Order matters: always use ORDER BY when you care which rows “first” means, otherwise the order is undefined. DISTINCT eliminates duplicate rows in the result based on the full row; DISTINCT ON (column_list) (advanced) keeps one row per distinct value of column_list. LIMIT and DISTINCT are applied after WHERE, SELECT, and ORDER BY in the logical processing order.

## Mini project

- **Deliverable:** `phase-1/sql/09_limit_distinct.sql` with: (1) a query that returns the single cheapest fruit (by price), (2) a query that returns the 2nd and 3rd cheapest fruits (ORDER BY price, LIMIT 2 OFFSET 1), (3) a query that returns all distinct colors from `fruits`. Run and verify row counts.
- **Time:** 20–30 min.
- **Scaffold:** Use `fruits`; for (1) and (2) filter out NULL prices and order by `price_cents ASC`.

## Check your understanding

1. Without ORDER BY, what does “LIMIT 5” guarantee?  
2. What does DISTINCT do?  
3. What is OFFSET used for?

<details>
<summary>Answers</summary>

1. At most 5 rows; it does not guarantee which 5 rows, because order is undefined without ORDER BY.  
2. It removes duplicate rows from the result set so each remaining row is unique.  
3. To skip a number of rows before applying LIMIT — e.g. “skip first 10, then return next 5” for pagination.
</details>

## What's next

Session 10 imports a real flat CSV (Airbnb listings) into one table so you can run these same SELECT/WHERE/ORDER BY/LIMIT/DISTINCT skills on messy real data and see why we later move to a relational design.
