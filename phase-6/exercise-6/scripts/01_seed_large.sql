-- Exercise 6 — Insert many rows (adjust limit for your machine; 100000 = ~few sec)
-- Database: rdbms_phase6

INSERT INTO events_large (name, status)
SELECT 'Event ' || i, CASE WHEN i % 3 = 0 THEN 'active' ELSE 'pending' END
FROM generate_series(1, 100000) i;
