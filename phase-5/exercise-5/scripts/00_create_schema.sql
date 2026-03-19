-- Exercise 5 — Bank accounts (for transfer and constraints)
-- Database: rdbms_phase5

DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
  id      int PRIMARY KEY,
  name    text NOT NULL,
  balance numeric(12,2) NOT NULL
);
