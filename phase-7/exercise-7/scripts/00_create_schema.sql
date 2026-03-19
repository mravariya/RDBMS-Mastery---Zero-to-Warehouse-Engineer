-- Exercise 7 — Minimal schema for admin exercise
-- Database: rdbms_phase7

DROP TABLE IF EXISTS orders;
CREATE TABLE orders ( order_id int PRIMARY KEY, customer_id int, order_date date );
