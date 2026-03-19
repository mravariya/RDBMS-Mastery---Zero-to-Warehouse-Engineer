# Session 8 — Data Types

**Phase:** 1 | **Estimated time:** 45 min | **Prereqs:** Session 7 (NULLs)

## The one concept

Every column has a type (text, integer, date, etc.). The type determines what values can be stored, how they’re compared, and how they behave in expressions — so “price” should be numeric and “name” text, not the other way around.

## The problem without it

If everything were stored as text, “100” would sort before “50” (string sort), and `price + 10` might fail or do the wrong thing. Wrong types cause bad comparisons, failed constraints, and confusing errors when you import real data.

## Step-by-step build

1. Create a table with explicit types (run in `rdbms_phase1`):

```sql
CREATE TABLE products (
  id          int,
  name        text,
  price       numeric(10,2),
  available   boolean,
  created_at  date
);
```

2. Insert valid rows:

```sql
INSERT INTO products (id, name, price, available, created_at) VALUES
  (1, 'Widget', 19.99, true, '2024-01-15'),
  (2, 'Gadget', 0.00, false, '2024-02-20');
```

3. Try inserting a non-numeric value into `price` (this should fail):

```sql
INSERT INTO products (id, name, price, available, created_at) VALUES
  (3, 'Thing', 'cheap', true, '2024-03-01');
```

   You should see an error similar to: `ERROR: invalid input syntax for type numeric: "cheap"`. That’s the type system protecting the column.

4. Compare numbers vs strings: create a temporary table with a text “number” column and see sort behavior:

```sql
CREATE TABLE demo_sort (val text);
INSERT INTO demo_sort VALUES ('100'), ('50'), ('9');
SELECT * FROM demo_sort ORDER BY val;
```

   Result: `100`, `50`, `9` (lexicographic). Then:

```sql
SELECT * FROM demo_sort ORDER BY val::int;
```

   Result: `9`, `50`, `100` (numeric). Drop it: `DROP TABLE demo_sort;`

5. Use common PostgreSQL types in a single query:

```sql
SELECT
  name,
  price,
  available,
  created_at,
  created_at + interval '1 month' AS one_month_later
FROM products;
```

## The concept explained

PostgreSQL types include: **text** (variable-length string), **int** / **bigint** (integers), **numeric(p,s)** or **decimal(p,s)** (exact decimal), **real** / **double precision** (floating point), **boolean** (true/false), **date**, **timestamp**, **interval**. Choosing the right type ensures correct comparison (e.g. dates order chronologically), valid constraints (e.g. CHECK (price >= 0)), and sensible storage. Casting: `value::type` or `CAST(value AS type)` converts when valid. Implicit casts exist for some combinations (e.g. int to numeric); invalid casts raise errors, which is what you want for bad data.

## Mini project

- **Deliverable:** `phase-1/sql/08_data_types.sql` that: (1) creates a table `events` with columns `id` (int), `title` (text), `happened_on` (date), `is_active` (boolean); (2) inserts two rows; (3) selects all events where `is_active` is true. Run and capture the result.
- **Time:** 25–35 min.
- **Scaffold:** Use the types above. For date, use format `'YYYY-MM-DD'`. For boolean use `true` or `false`.

## Check your understanding

1. Why might storing a price as text be a bad idea?  
2. How do you convert a text column `val` to integer in a query?  
3. What type would you use for “number of items in stock” that might be large?

<details>
<summary>Answers</summary>

1. Text sorts lexicographically (“100” before “50”), and arithmetic like `price + 10` may fail or behave unexpectedly.  
2. Use a cast: `val::int` or `CAST(val AS int)`.  
3. `int` for moderate size; `bigint` if values can exceed about ±2.1 billion.
</details>

## What's next

Session 9 adds LIMIT (how many rows to return) and DISTINCT (remove duplicate rows), so you can ask for “top 10” and “unique values” without learning more syntax.
