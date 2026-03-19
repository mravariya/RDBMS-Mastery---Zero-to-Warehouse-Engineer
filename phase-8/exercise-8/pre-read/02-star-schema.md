# Star schema

**Pre-read for Exercise 8**

**Star schema:** One **fact table** (measures: sales amount, quantity) with **foreign keys** to **dimension tables** (customer, product, date, store). Dimensions are denormalized (e.g. product name, category in one table). Queries join fact to dimensions and aggregate. **Snowflake:** normalized dimensions (split into sub-dimensions). Star is simpler and common for analytics.
