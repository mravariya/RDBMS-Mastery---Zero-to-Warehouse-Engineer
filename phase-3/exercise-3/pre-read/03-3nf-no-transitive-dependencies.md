# 3NF — No transitive dependencies

**Pre-read for Exercise 3**

**Third Normal Form:** Table is in 2NF and no non-key column depends on another non-key column. Example: if you have (product_id, supplier_id, supplier_name), supplier_name depends on supplier_id, not on product_id — that’s transitive. Move supplier_id and supplier_name to a suppliers table; keep only supplier_id in the product table.
