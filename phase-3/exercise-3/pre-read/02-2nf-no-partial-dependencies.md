# 2NF — No partial dependencies

**Pre-read for Exercise 3**

**Second Normal Form:** Table is in 1NF and every non-key column depends on the **whole** primary key, not just part of it. If the PK is composite (e.g. order_id, product_id), a column that depends only on product_id (e.g. product_name) is a partial dependency — move it to a table where product_id is the PK.
