# ROLLUP, CUBE, GROUPING SETS

**Pre-read for Exercise 8**

**GROUP BY** gives one row per group. **ROLLUP(a, b, c):** subtotals for (a,b,c), (a,b), (a), and grand total. **CUBE(a, b, c):** all combinations of grouping. **GROUPING SETS:** explicit list of grouping combinations. Use for reports with subtotals and grand totals without multiple queries.
