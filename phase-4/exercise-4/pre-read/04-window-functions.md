# Window functions

**Pre-read for Exercise 4**

**Window function:** Computes a value over a "window" of rows (partition) without collapsing rows. OVER (PARTITION BY col ORDER BY col). **ROW_NUMBER():** 1, 2, 3 per partition. **RANK():** Same rank for ties; gaps. **LAG(col):** Previous row's value. **LEAD(col):** Next row's value. Use for "top N per group," running totals, and before/after comparisons.
