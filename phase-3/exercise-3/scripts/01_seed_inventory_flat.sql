-- Exercise 3 — Seed flat inventory
-- Database: rdbms_phase3

INSERT INTO inventory_flat (product_id, product_name, category, supplier_id, supplier_name, warehouse_id, qty) VALUES
  (1, 'Widget', 'Tools', 10, 'Acme', 100, 50),
  (2, 'Gadget', 'Electronics', 10, 'Acme', 100, 20),
  (1, 'Widget', 'Tools', 10, 'Acme', 101, 30);
