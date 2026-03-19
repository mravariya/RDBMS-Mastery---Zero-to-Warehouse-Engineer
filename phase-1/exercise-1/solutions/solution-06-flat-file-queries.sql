-- Solution 6: Flat file queries
-- Database: rdbms_phase1, table: airbnb_sample

-- 1. All Brooklyn listings
SELECT name, neighbourhood, room_type, price
FROM airbnb_sample
WHERE neighbourhood = 'Brooklyn';

-- 2. Available Brooklyn only
SELECT name, neighbourhood, room_type, price
FROM airbnb_sample
WHERE neighbourhood = 'Brooklyn' AND availability_365 > 0;

-- 3. Distinct neighbourhoods
SELECT DISTINCT neighbourhood FROM airbnb_sample ORDER BY neighbourhood;

-- 4. Distinct room types in Brooklyn
SELECT DISTINCT room_type
FROM airbnb_sample
WHERE neighbourhood = 'Brooklyn'
ORDER BY room_type;

-- 5. Sort by price (text sort — order can look wrong)
SELECT name, price, neighbourhood
FROM airbnb_sample
ORDER BY price ASC;
-- Note: price is text, so sort is lexicographic: "150" comes before "95", "38" before "85", etc.
-- For "cheapest first" we need to convert price to numeric (see Challenge 7).
