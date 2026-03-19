# B-tree index

**Pre-read for Exercise 6**

A B-tree index is a sorted structure the database uses to find rows by key without scanning the whole table. Lookup by indexed column(s) is O(log n). PostgreSQL uses B-trees by default for CREATE INDEX. Good for WHERE, ORDER BY, and JOINs on the indexed columns.
