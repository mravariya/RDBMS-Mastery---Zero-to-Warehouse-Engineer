# GROUP BY and HAVING

**Pre-read for Exercise 4**

**GROUP BY:** Collapse rows into groups; use with aggregates (COUNT, SUM, AVG, MIN, MAX). Example: GROUP BY customer_id gives one row per customer; then SUM(amount) per customer. **HAVING:** Filter groups (after aggregation). WHERE filters rows before grouping; HAVING filters groups. Example: HAVING COUNT(*) > 5 to keep only groups with more than 5 rows.
