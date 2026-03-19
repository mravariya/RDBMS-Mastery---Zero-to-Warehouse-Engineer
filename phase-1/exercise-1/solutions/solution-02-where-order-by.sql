-- Solution 2: WHERE and ORDER BY
-- Database: rdbms_phase1, table: fruits

-- 1. Filter by color
SELECT * FROM fruits WHERE color = 'red';

-- 2. Filter with AND
SELECT * FROM fruits WHERE color = 'yellow' AND price_cents < 35;

-- 3. Filter with OR
SELECT name, color FROM fruits WHERE color = 'red' OR color = 'yellow';

-- 4. Sort ascending (exclude NULLs)
SELECT * FROM fruits WHERE price_cents IS NOT NULL ORDER BY price_cents ASC;

-- 5. Sort descending, then by name
SELECT name, color, price_cents
FROM fruits
ORDER BY price_cents DESC, name ASC;
