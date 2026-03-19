-- Exercise 6 — Large table for indexing practice
-- Database: rdbms_phase6

DROP TABLE IF EXISTS events_large;
CREATE TABLE events_large (
  id         bigserial PRIMARY KEY,
  name       text,
  status     text,
  created_at timestamptz DEFAULT now()
);

-- Seed a few; use 01_seed_large.sql to add many rows (e.g. generate_series)
-- CREATE INDEX after loading: CREATE INDEX idx_events_large_status ON events_large(status);
