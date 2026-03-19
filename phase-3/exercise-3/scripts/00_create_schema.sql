-- Exercise 3 — Flat inventory + normalized stubs
-- Database: rdbms_phase3

DROP TABLE IF EXISTS inventory_flat;
CREATE TABLE inventory_flat (
  product_id    int,
  product_name  text,
  category      text,
  supplier_id   int,
  supplier_name text,
  warehouse_id  int,
  qty           int
);

-- Normalized (3NF) schema for challenges
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products_nf;
DROP TABLE IF EXISTS suppliers;
CREATE TABLE suppliers ( supplier_id int PRIMARY KEY, name text );
CREATE TABLE products_nf ( product_id int PRIMARY KEY, name text, category text, supplier_id int REFERENCES suppliers(supplier_id) );
CREATE TABLE warehouses ( warehouse_id int PRIMARY KEY, location text );
CREATE TABLE inventory ( product_id int REFERENCES products_nf(product_id), warehouse_id int REFERENCES warehouses(warehouse_id), qty int NOT NULL, PRIMARY KEY (product_id, warehouse_id) );
