-- Exercise 1 — Seed data: products
-- Run after 00_create_schema.sql and 01_seed_fruits.sql

INSERT INTO products (id, name, price, available, created_at) VALUES
  (1, 'Widget',    19.99, true,  '2024-01-15'),
  (2, 'Gadget',     0.00, false, '2024-02-20'),
  (3, 'Thing',     99.50, true,  '2024-03-01'),
  (4, 'Gizmo',     12.00, true,  '2024-01-10'),
  (5, 'Doohickey',  NULL,  false, '2024-02-05');

\echo 'Inserted 5 rows into products.'
