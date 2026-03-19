-- Exercise 1 — Seed data: events
-- Run after 00_create_schema.sql

INSERT INTO events (id, title, happened_on, is_active) VALUES
  (1, 'Launch',     '2024-01-01', true),
  (2, 'Review',     '2024-02-15', true),
  (3, 'Workshop',   '2024-03-10', false),
  (4, 'Webinar',    '2024-01-20', true),
  (5, 'Hackathon',  '2024-04-01', true);

\echo 'Inserted 5 rows into events.'
