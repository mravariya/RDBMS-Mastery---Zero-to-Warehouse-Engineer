-- Solution 5: LIMIT and DISTINCT
-- Database: rdbms_phase1, tables: fruits, products

-- 1. First 3 fruits (deterministic order)
SELECT * FROM fruits ORDER BY name LIMIT 3;

-- 2. Single cheapest fruit
SELECT * FROM fruits
WHERE price_cents IS NOT NULL
ORDER BY price_cents ASC
LIMIT 1;

-- 3. Second and third cheapest
SELECT * FROM fruits
WHERE price_cents IS NOT NULL
ORDER BY price_cents ASC
LIMIT 2 OFFSET 1;

-- 4. Distinct colors
SELECT DISTINCT color FROM fruits ORDER BY color;

-- 5. Distinct (color, price) pairs
SELECT DISTINCT color, price_cents
FROM fruits
WHERE price_cents IS NOT NULL
ORDER BY color, price_cents;
