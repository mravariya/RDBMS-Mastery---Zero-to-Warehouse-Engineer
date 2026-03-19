# Primary keys

**Pre-read for Exercise 2**

## What is a primary key (PK)?

A column (or set of columns) that **uniquely identifies** each row in a table. No two rows can have the same PK value; the PK cannot be NULL.

## Why use one?

- Gives every row a stable identity.
- Lets other tables reference this row via a **foreign key**.
- In PostgreSQL: `CREATE TABLE t ( id int PRIMARY KEY, ... );` or `PRIMARY KEY (id)` at the end of the column list.

## Example

In `customers`, `customer_id` is the PK. In `orders`, `order_id` is the PK, and `customer_id` is a foreign key pointing to `customers`.
