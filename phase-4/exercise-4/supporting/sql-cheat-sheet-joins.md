# Cheat sheet — Joins & windows

INNER JOIN: FROM a INNER JOIN b ON a.id = b.a_id  
LEFT JOIN: FROM a LEFT JOIN b ON a.id = b.a_id  
GROUP BY col: one row per col; use with COUNT, SUM, AVG, MIN, MAX  
HAVING: filter after GROUP BY  
WITH cte AS (SELECT ...) SELECT * FROM cte  
ROW_NUMBER() OVER (PARTITION BY x ORDER BY y)  
RANK() OVER (PARTITION BY x ORDER BY y)  
LAG(col) OVER (PARTITION BY x ORDER BY y), LEAD(col) OVER (...)
