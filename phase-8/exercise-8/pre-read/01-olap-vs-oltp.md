# OLTP vs OLAP

**Pre-read for Exercise 8**

**OLTP:** Transactional systems (orders, payments); many small reads/writes; normalized schema. **OLAP:** Analytical systems (reporting, dashboards); few large scans; denormalized or star schema for fast aggregation. Data often flows OLTP → ETL → data warehouse (OLAP). We query the warehouse with analytical SQL (GROUP BY, ROLLUP, etc.).
