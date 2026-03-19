-- Exercise 1 — Create schema (run first)
-- Database: rdbms_phase1
-- Safe to re-run: drops tables if they exist, then recreates them.

\echo 'Dropping existing Exercise 1 tables (if any)...'
DROP TABLE IF EXISTS airbnb_sample;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS fruits;

\echo 'Creating tables...'

-- Simple table for SELECT, WHERE, ORDER BY, NULLs
CREATE TABLE fruits (
  name        text,
  color       text,
  price_cents int
);

-- For data types and expressions
CREATE TABLE products (
  id          int,
  name        text,
  price       numeric(10,2),
  available   boolean,
  created_at  date
);

-- Extra practice
CREATE TABLE events (
  id          int,
  title       text,
  happened_on date,
  is_active   boolean
);

-- Flat table for Brooklyn-style challenges (like a mini airbnb list)
CREATE TABLE airbnb_sample (
  id                bigint,
  name              text,
  neighbourhood     text,
  room_type         text,
  price             text,
  minimum_nights    int,
  availability_365  int
);

\echo 'Schema created. Now run 01_seed_fruits.sql through 04_seed_airbnb_sample.sql to load data.'
