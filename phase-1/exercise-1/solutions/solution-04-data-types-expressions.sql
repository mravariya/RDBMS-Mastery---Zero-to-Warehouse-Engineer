-- Solution 4: Data types and expressions
-- Database: rdbms_phase1, tables: products, events

-- 1. Products with a price
SELECT name, price, available
FROM products
WHERE price IS NOT NULL
ORDER BY price ASC;

-- 2. Available products only
SELECT id, name, price
FROM products
WHERE available = true;

-- 3. Events on or after 2024-02-01
SELECT title, happened_on
FROM events
WHERE happened_on >= '2024-02-01'
ORDER BY happened_on ASC;

-- 4. Price in cents (expression)
SELECT name, price, (price * 100)::int AS price_cents
FROM products
WHERE price IS NOT NULL;

-- 5. Active events only
SELECT *
FROM events
WHERE is_active = true
ORDER BY happened_on DESC;
