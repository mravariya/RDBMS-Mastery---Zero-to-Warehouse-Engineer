-- Exercise 2 — Seed flat sales (redundant data for Challenge 1)
-- Database: rdbms_phase2

INSERT INTO sales_flat (order_id, order_date, customer_id, customer_name, product_id, product_name, unit_price, qty) VALUES
  (1, '2024-01-10', 1, 'Alice', 1, 'Widget', 19.99, 2),
  (1, '2024-01-10', 1, 'Alice', 2, 'Gadget', 9.99, 1),
  (2, '2024-01-15', 2, 'Bob', 1, 'Widget', 19.99, 1),
  (3, '2024-01-20', 1, 'Alice', 2, 'Gadget', 9.99, 3);
