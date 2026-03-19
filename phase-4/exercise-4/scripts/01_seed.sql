-- Exercise 4 — Seed data
-- Database: rdbms_phase4

INSERT INTO customers (customer_id, name, email) VALUES (1,'Alice','alice@ex.com'), (2,'Bob','bob@ex.com'), (3,'Carol',NULL);
INSERT INTO products (product_id, name, unit_price) VALUES (1,'Widget',19.99), (2,'Gadget',9.99);
INSERT INTO orders (order_id, customer_id, order_date) VALUES (1,1,'2024-01-10'), (2,1,'2024-01-15'), (3,2,'2024-01-20');
INSERT INTO order_items (order_id, product_id, qty) VALUES (1,1,2), (1,2,1), (2,1,1), (3,2,5);
