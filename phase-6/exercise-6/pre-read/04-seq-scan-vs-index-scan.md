# Seq Scan vs Index Scan

**Pre-read for Exercise 6**

**Seq Scan:** read every row (expensive on large tables). **Index Scan:** use index to find matching rows (cheap when selective). The planner chooses based on cost. If your query filters on an unindexed column, you’ll often see Seq Scan. Add an index on that column (or composite) and re-run EXPLAIN ANALYZE to see Index Scan and lower time.
