# Join types

**Pre-read for Exercise 4**

**INNER JOIN:** Only rows that match in both tables. **LEFT JOIN:** All from left, match from right (NULLs where no match). **RIGHT JOIN:** All from right. **FULL OUTER JOIN:** All from both, NULLs where no match. **CROSS JOIN:** Every row of A with every row of B. **SELF JOIN:** Table joined to itself (e.g. employee → manager). Use ON to specify the join condition (e.g. orders.customer_id = customers.customer_id).
