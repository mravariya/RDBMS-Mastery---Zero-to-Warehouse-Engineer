-- Exercise 1 — Full schema (reference copy)
-- Same as scripts/00_create_schema.sql. Use scripts to create; this is for reading.

CREATE TABLE fruits (
  name        text,
  color       text,
  price_cents int
);

CREATE TABLE products (
  id          int,
  name        text,
  price       numeric(10,2),
  available   boolean,
  created_at  date
);

CREATE TABLE events (
  id          int,
  title       text,
  happened_on date,
  is_active   boolean
);

CREATE TABLE airbnb_sample (
  id                bigint,
  name              text,
  neighbourhood     text,
  room_type         text,
  price             text,
  minimum_nights    int,
  availability_365  int
);
