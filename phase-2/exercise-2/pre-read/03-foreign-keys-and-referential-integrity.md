# Foreign keys and referential integrity

**Pre-read for Exercise 2**

## Foreign key (FK)

A column (or set of columns) in one table that **references the primary key** of another table. Example: `orders.customer_id` references `customers.customer_id`.

## Referential integrity

The database enforces that every FK value exists in the referenced table. You cannot insert an order with `customer_id = 99` if there is no customer with id 99. You cannot delete a customer who has orders (unless you use CASCADE or first delete the orders). Trying to delete that customer **raises an error** — that’s the integrity check.

## In PostgreSQL

```sql
ALTER TABLE orders
  ADD CONSTRAINT fk_orders_customer
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
```

Deleting a customer who has orders will fail with a referential integrity violation until you handle the child rows.
