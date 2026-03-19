# Schema reference — Exercise 2

Database: **rdbms_phase2**

## sales_flat (flat table)

| Column        | Type        |
|---------------|-------------|
| order_id      | int         |
| order_date    | date        |
| customer_id   | int         |
| customer_name | text        |
| product_id    | int         |
| product_name  | text        |
| unit_price    | numeric     |
| qty           | int         |

## customers

| Column      | Type | Key |
|-------------|------|-----|
| customer_id | int  | PK  |
| name        | text |     |
| email       | text |     |

## products

| Column     | Type        | Key |
|------------|-------------|-----|
| product_id | int         | PK  |
| name       | text        |     |
| unit_price | numeric(10,2)|     |

## orders

| Column      | Type | Key |
|-------------|------|-----|
| order_id    | int  | PK  |
| customer_id | int  | FK → customers |
| order_date  | date |     |

## order_items

| Column     | Type | Key |
|------------|------|-----|
| order_id   | int  | PK, FK → orders |
| product_id | int  | PK, FK → products |
| qty        | int  |     |
