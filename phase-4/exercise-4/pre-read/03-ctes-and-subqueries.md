# CTEs and subqueries

**Pre-read for Exercise 4**

**CTE (Common Table Expression):** WITH name AS (SELECT ...) SELECT * FROM name. Lets you name a subquery and reuse it; improves readability. **Subquery:** A SELECT inside another SELECT (in FROM, WHERE, or SELECT list). **Correlated subquery:** References outer query (runs per row). Prefer CTEs for complex logic.
