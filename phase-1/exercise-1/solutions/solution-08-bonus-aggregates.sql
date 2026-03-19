-- Solution 8: Bonus aggregates (preview)
-- Database: rdbms_phase1, tables: fruits, airbnb_sample

-- 1. Count rows in fruits
SELECT COUNT(*) FROM fruits;

-- 2. Count non-NULL prices
SELECT COUNT(price_cents) FROM fruits;
-- Or: SELECT COUNT(*) FROM fruits WHERE price_cents IS NOT NULL;

-- 3. Min and max price
SELECT MIN(price_cents) AS min_price, MAX(price_cents) AS max_price FROM fruits;

-- 4. Count by neighbourhood
SELECT neighbourhood, COUNT(*) AS listing_count
FROM airbnb_sample
GROUP BY neighbourhood
ORDER BY listing_count DESC;
