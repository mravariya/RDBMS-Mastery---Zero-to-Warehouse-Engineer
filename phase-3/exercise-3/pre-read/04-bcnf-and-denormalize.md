# BCNF and when to denormalize

**Pre-read for Exercise 3**

**BCNF (Boyce-Codd):** Every determinant is a candidate key. Edge cases appear when you have overlapping candidate keys. For most designs, 3NF is enough. **Denormalize** when you intentionally keep redundant data for read performance (e.g. storing a copy of product name in an order_items table so reports don’t need to join). Trade-off: faster reads vs. update anomalies; use when reads dominate and updates are controlled.
