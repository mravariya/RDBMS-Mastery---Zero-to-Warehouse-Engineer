-- Solution 3: Normalized tables with PKs and FKs
-- Database: rdbms_phase2

CREATE TABLE customers (
  customer_id int PRIMARY KEY,
  name        text NOT NULL,
  email       text
);

CREATE TABLE products (
  product_id  int PRIMARY KEY,
  name        text NOT NULL,
  unit_price  numeric(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id    int PRIMARY KEY,
  customer_id int NOT NULL REFERENCES customers(customer_id),
  order_date  date NOT NULL
);

CREATE TABLE order_items (
  order_id   int REFERENCES orders(order_id),
  product_id int REFERENCES products(product_id),
  qty        int NOT NULL CHECK (qty > 0),
  PRIMARY KEY (order_id, product_id)
);
