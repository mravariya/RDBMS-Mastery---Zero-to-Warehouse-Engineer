# Schema reference — Exercise 3

Database: **rdbms_phase3**

**inventory_flat:** product_id, product_name, category, supplier_id, supplier_name, warehouse_id, qty.

**Normalized:** suppliers(supplier_id PK, name), products_nf(product_id PK, name, category, supplier_id FK), warehouses(warehouse_id PK, location), inventory(product_id FK, warehouse_id FK, qty, PK (product_id, warehouse_id)).
