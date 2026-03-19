-- Exercise 8 — Seed star schema
-- Database: rdbms_phase8

INSERT INTO dim_product VALUES (1,'Widget','Tools'), (2,'Gadget','Electronics');
INSERT INTO dim_customer VALUES (1,'Alice','North'), (2,'Bob','South');
INSERT INTO dim_date VALUES (1,'2024-01-10'::date,1,2024), (2,'2024-01-15'::date,1,2024);
INSERT INTO sales_fact VALUES (1,1,1,1,2,39.98), (2,2,1,2,1,9.99), (3,1,2,1,1,19.99);
