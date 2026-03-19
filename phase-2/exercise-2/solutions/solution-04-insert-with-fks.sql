-- Solution 4: INSERT in dependency order
-- Database: rdbms_phase2

INSERT INTO customers (customer_id, name, email) VALUES
  (1, 'Alice', 'alice@example.com'),
  (2, 'Bob', 'bob@example.com');

INSERT INTO products (product_id, name, unit_price) VALUES
  (1, 'Widget', 19.99),
  (2, 'Gadget', 9.99);

INSERT INTO orders (order_id, customer_id, order_date) VALUES
  (1, 1, '2024-03-01');

INSERT INTO order_items (order_id, product_id, qty) VALUES
  (1, 1, 2),
  (1, 2, 1);
