# Challenge 2 — 2NF split

**Goal:** Given a 1NF table with composite PK (e.g. warehouse_id, product_id) and a column that depends only on product_id, write CREATE TABLE for the split: one table with product-level attributes (PK product_id), one with warehouse-product qty (composite PK). Deliverable: .sql file.
