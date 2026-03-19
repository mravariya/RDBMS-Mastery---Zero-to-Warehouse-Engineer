# Session 5 — First SELECT

**Phase:** 1 | **Estimated time:** 45 min | **Prereqs:** Session 4 (connected to `rdbms_phase1`)

## The one concept

SELECT is how you read data from a table: you name the columns (or `*` for all) and the table, and the database returns rows that match.

## The problem without it

Without SELECT you can’t read data. INSERT would add rows you couldn’t see; you’d have no way to ask “what’s in this table?” SELECT is the primary way you query data in SQL.

## Step-by-step build

1. Connect to your Phase 1 database (terminal or DBeaver):

```bash
psql -h localhost -p 5432 -U $USER -d rdbms_phase1
```

2. Create a small table and insert a few rows (we’ll learn INSERT properly later; for now copy-paste):

```sql
CREATE TABLE fruits (
  name text,
  color text,
  price_cents int
);

INSERT INTO fruits (name, color, price_cents) VALUES
  ('apple', 'red', 50),
  ('banana', 'yellow', 30),
  ('grape', 'purple', 100);
```

3. Select all columns from the table:

```sql
SELECT * FROM fruits;
```

   You should see 3 rows with `name`, `color`, `price_cents`.

4. Select only specific columns (order matters in the result):

```sql
SELECT name, price_cents FROM fruits;
```

5. Select with expressions (no table change, just the result):

```sql
SELECT name, price_cents, price_cents / 100.0 AS price_dollars FROM fruits;
```

6. Select with a literal column (same value on every row):

```sql
SELECT name, 'fruit' AS type FROM fruits;
```

## The concept explained

SELECT is a statement that returns a result set (rows and columns). You specify: what to return (column list or `*`), and from where (one or more tables, or in advanced cases subqueries). The database evaluates the query and sends back rows. Column names can be renamed with `AS`. Expressions (e.g. `price_cents / 100.0`) are computed per row. No data in the table is changed; SELECT only reads. Later we’ll add WHERE (filter rows), ORDER BY (sort), and LIMIT (limit rows).

## Mini project

- **Deliverable:** A file `phase-1/sql/05_select_practice.sql` with at least three different SELECT statements against `fruits`: one with `*`, one with two columns, one with an expression and an `AS` alias. Run them and note the outputs.
- **Time:** 20–30 min.
- **Scaffold:** Use the `fruits` table from step 2. Add a fourth row with `INSERT INTO fruits (name, color, price_cents) VALUES ('orange', 'orange', 40);` then write SELECTs that show all names, names and prices in dollars, and names with a constant column `category` = `'produce'`.

## Check your understanding

1. What does `SELECT * FROM fruits;` return?  
2. Does SELECT change any data in the table?  
3. What is the purpose of `AS` in `SELECT price_cents / 100.0 AS price_dollars`?

<details>
<summary>Answers</summary>

1. All columns and all rows from the table `fruits`.  
2. No; SELECT only reads data and returns a result set.  
3. It gives a name (alias) to the expression column in the result set so the column has a meaningful label.
</details>

## What's next

Session 6 adds WHERE (to filter rows) and ORDER BY (to sort them), so you can ask for “only red fruits” and “sorted by price”.
