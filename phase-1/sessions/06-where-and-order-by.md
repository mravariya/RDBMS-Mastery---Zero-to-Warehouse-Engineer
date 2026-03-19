# Session 6 — WHERE and ORDER BY

**Phase:** 1 | **Estimated time:** 45 min | **Prereqs:** Session 5 (First SELECT)

## The one concept

WHERE filters which rows are returned; ORDER BY sorts those rows. Together they let you ask for “only rows that match a condition” and “in this order”.

## The problem without it

Without WHERE you get every row every time — you can’t ask “only Brooklyn” or “only available.” Without ORDER BY the order is undefined, so “top 10 cheapest” is meaningless. Filtering and ordering are what turn a table dump into an answer.

## Step-by-step build

1. Use the same `fruits` table from Session 5 (or recreate it if needed). Ensure you’re in `rdbms_phase1`.

2. Filter rows with WHERE (only rows that satisfy the condition):

```sql
SELECT * FROM fruits WHERE color = 'red';
```

3. Combine conditions with AND:

```sql
SELECT * FROM fruits WHERE color = 'red' AND price_cents < 60;
```

4. Use OR (and optional parentheses for clarity):

```sql
SELECT * FROM fruits WHERE color = 'red' OR color = 'yellow';
```

5. Sort with ORDER BY (default is ascending):

```sql
SELECT * FROM fruits ORDER BY price_cents;
```

6. Explicit ascending and descending:

```sql
SELECT * FROM fruits ORDER BY price_cents ASC;
SELECT * FROM fruits ORDER BY price_cents DESC;
```

7. Filter then sort (WHERE is applied first, then ORDER BY):

```sql
SELECT * FROM fruits WHERE price_cents >= 30 ORDER BY price_cents DESC;
```

8. Order by multiple columns (e.g. color then price):

```sql
SELECT * FROM fruits ORDER BY color ASC, price_cents DESC;
```

## What breaks without it

Run:

```sql
SELECT * FROM fruits;
```

You get all rows in arbitrary order. To answer “what’s the cheapest fruit?” you’d have to scan the result yourself. With ORDER BY you get a well-defined order; with LIMIT (Session 9) you can take the first N rows. Without WHERE, “only red fruits” would require filtering in an external tool or by hand.

## The concept explained

WHERE is a predicate: the database evaluates it for each row and keeps only rows where the expression is true. Comparison operators include `=`, `<>`, `<`, `>`, `<=`, `>=`; later you’ll use `IN`, `BETWEEN`, `LIKE`. ORDER BY sorts the result set; you list columns and optionally ASC/DESC. NULLs sort last in ASC and first in DESC (by default in PostgreSQL). Execution order is: FROM → WHERE → SELECT list → ORDER BY, so you can’t use a SELECT alias in WHERE (it doesn’t exist yet), but you can in ORDER BY.

## Mini project

- **Deliverable:** `phase-1/sql/06_where_order_by.sql` with queries that: (1) list fruits with `price_cents` &gt; 30, (2) list red or yellow fruits sorted by price ascending, (3) list the single most expensive fruit (ORDER BY price_cents DESC plus LIMIT 1 — you can peek at Session 9 or use LIMIT 1 here).
- **Time:** 25–35 min.
- **Scaffold:** Same `fruits` table. Add 2 more rows if you like, then write and run the three queries.

## Check your understanding

1. In what order does the database logically apply WHERE vs ORDER BY?  
2. What does `ORDER BY price_cents DESC` do?  
3. Can you use a column alias from the SELECT list in the WHERE clause in PostgreSQL?

<details>
<summary>Answers</summary>

1. WHERE is applied first (filter rows), then ORDER BY (sort the remaining rows).  
2. It sorts the result set by `price_cents` in descending order (highest first).  
3. No. WHERE is evaluated before the SELECT list, so the alias doesn’t exist yet. You can use the alias in ORDER BY.
</details>

## What's next

Session 7 covers NULLs: what they mean and how to handle them with IS NULL and IS NOT NULL so missing data doesn’t break your filters.
