-- Exercise 1 — Seed data: fruits
-- Run after 00_create_schema.sql

INSERT INTO fruits (name, color, price_cents) VALUES
  ('apple',   'red',    50),
  ('banana',  'yellow', 30),
  ('grape',   'purple', 100),
  ('mango',   'orange', NULL),
  ('orange',  'orange', 40),
  ('kiwi',    'green',  60),
  ('apple',   'green',  45),
  ('banana',  'yellow', 28),
  ('lemon',   'yellow', 25),
  ('cherry',  'red',    90);

\echo 'Inserted 10 rows into fruits.'
