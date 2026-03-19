-- Solution 7: Brooklyn top 10 cheapest (capstone)
-- Database: rdbms_phase1, table: airbnb_sample
-- Price is text; we convert to numeric for correct ordering.

SELECT name, neighbourhood, room_type, price, availability_365
FROM (
  SELECT *,
         NULLIF(TRIM(price), '')::numeric AS price_num
  FROM airbnb_sample
  WHERE neighbourhood = 'Brooklyn'
    AND availability_365 > 0
    AND TRIM(price) <> ''
    AND price IS NOT NULL
) sub
WHERE price_num IS NOT NULL
ORDER BY price_num ASC
LIMIT 10;
