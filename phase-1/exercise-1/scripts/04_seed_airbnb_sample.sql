-- Exercise 1 — Seed data: airbnb_sample (flat table, Brooklyn-style)
-- Run after 00_create_schema.sql
-- Price stored as text on purpose (like real CSVs with "$" and commas)

INSERT INTO airbnb_sample (id, name, neighbourhood, room_type, price, minimum_nights, availability_365) VALUES
  (1,  'Cozy room in Bushwick',     'Brooklyn', 'Private room',  '85',  2, 120),
  (2,  'Bright apt near park',      'Brooklyn', 'Entire home',    '150', 3, 0),
  (3,  'Shared loft',              'Brooklyn', 'Shared room',    '45',  1, 200),
  (4,  'Quiet studio',             'Brooklyn', 'Entire home',    '120', 2, 90),
  (5,  'Manhattan view',           'Manhattan', 'Entire home',   '250', 5, 30),
  (6,  'Brooklyn brownstone',      'Brooklyn', 'Private room',   '95',  2, 365),
  (7,  'Budget bunk',              'Brooklyn', 'Shared room',    '38',  1, 180),
  (8,  'Garden apartment',         'Brooklyn', 'Entire home',    '175', 4, 0),
  (9,  'Downtown loft',            'Manhattan', 'Entire home',   '300', 2, 15),
  (10, 'Brooklyn cheap stay',      'Brooklyn', 'Private room',   '62',  1, 250),
  (11, 'Artsy room',               'Brooklyn', 'Private room',   '78',  2, 100),
  (12, 'Manhattan shared',         'Manhattan', 'Shared room',   '65',  1, 80),
  (13, 'Brooklyn family size',     'Brooklyn', 'Entire home',    '200', 7, 0),
  (14, 'Brooklyn minimal',         'Brooklyn', 'Private room',   '55',  1, 365),
  (15, 'Queens quiet',             'Queens',   'Entire home',    '90',  2, 200);

\echo 'Inserted 15 rows into airbnb_sample.'
