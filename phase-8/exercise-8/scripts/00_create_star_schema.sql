-- Exercise 8 — Star schema (local PostgreSQL)
-- Database: rdbms_phase8

DROP TABLE IF EXISTS sales_fact;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_customer;
DROP TABLE IF EXISTS dim_date;

CREATE TABLE dim_product ( product_id int PRIMARY KEY, product_name text, category text );
CREATE TABLE dim_customer ( customer_id int PRIMARY KEY, customer_name text, region text );
CREATE TABLE dim_date ( date_id int PRIMARY KEY, day date, month int, year int );
CREATE TABLE sales_fact (
  sale_id     int PRIMARY KEY,
  product_id  int REFERENCES dim_product(product_id),
  customer_id int REFERENCES dim_customer(customer_id),
  date_id     int REFERENCES dim_date(date_id),
  quantity    int NOT NULL,
  amount      numeric(12,2) NOT NULL
);
