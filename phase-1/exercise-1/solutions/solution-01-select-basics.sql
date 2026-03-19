-- Solution 1: SELECT basics
-- Database: rdbms_phase1, table: fruits

-- 1. All columns
SELECT * FROM fruits;

-- 2. Two columns
SELECT name, price_cents FROM fruits;

-- 3. Expression and alias
SELECT name, price_cents, price_cents / 100.0 AS price_dollars FROM fruits;

-- 4. Constant column
SELECT name, 'produce' AS category FROM fruits;
