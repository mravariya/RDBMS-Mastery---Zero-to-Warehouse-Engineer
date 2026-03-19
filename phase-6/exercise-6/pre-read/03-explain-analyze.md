# EXPLAIN and EXPLAIN ANALYZE

**Pre-read for Exercise 6**

**EXPLAIN** shows the plan (no execution). **EXPLAIN ANALYZE** runs the query and shows actual rows and time. Look for: Seq Scan (full table) vs Index Scan, cost, rows estimate vs actual. Use it to see why a query is slow and whether an index is used.
