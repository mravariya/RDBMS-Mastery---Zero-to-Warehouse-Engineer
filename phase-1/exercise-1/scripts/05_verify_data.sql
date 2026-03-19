-- Exercise 1 — Verify schema and row counts (run after 00–04)
-- Run: psql -h localhost -U $USER -d rdbms_phase1 -f 05_verify_data.sql

\echo '=== Tables in rdbms_phase1 (public schema) ==='
\dt public.*

\echo ''
\echo '=== Row counts (expected: fruits=10, products=5, events=5, airbnb_sample=15) ==='
SELECT 'fruits'       AS table_name, COUNT(*) AS rows FROM fruits
UNION ALL
SELECT 'products',     COUNT(*) FROM products
UNION ALL
SELECT 'events',       COUNT(*) FROM events
UNION ALL
SELECT 'airbnb_sample', COUNT(*) FROM airbnb_sample;

\echo ''
\echo '=== Sample: first 2 rows from fruits ==='
SELECT * FROM fruits LIMIT 2;

\echo ''
\echo '=== Sample: Brooklyn listings count ==='
SELECT COUNT(*) AS brooklyn_count FROM airbnb_sample WHERE neighbourhood = 'Brooklyn';
