-- Solution 3: NULLs and filters
-- Database: rdbms_phase1, table: fruits

-- 1. Find missing price
SELECT * FROM fruits WHERE price_cents IS NULL;

-- 2. Find known prices, ordered
SELECT name, price_cents
FROM fruits
WHERE price_cents IS NOT NULL
ORDER BY price_cents ASC;

-- 3. Wrong way (returns 0 rows)
-- SELECT * FROM fruits WHERE price_cents = NULL;
-- Explanation: = NULL evaluates to NULL (unknown), not true, so no row satisfies the condition.

-- 4. Filter and sort with NULLs excluded
SELECT name, color, price_cents
FROM fruits
WHERE price_cents IS NOT NULL
ORDER BY price_cents DESC;
