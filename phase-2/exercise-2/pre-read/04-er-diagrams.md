# ER diagrams

**Pre-read for Exercise 2**

## Purpose

An Entity-Relationship diagram shows **entities** (tables), **attributes** (columns), and **relationships** (e.g. “one customer has many orders”).

## Basics

- **Entity:** a table (e.g. Customer, Product, Order).
- **Relationship:** line between entities; often “one-to-many” (one customer, many orders).
- **Cardinality:** 1:1, 1:N, M:N. For sales: Customer 1 — N Orders, Order N — 1 Customer; Order N — M Order_items — M Products.

Drawing the ER diagram before writing CREATE TABLE helps you get the tables and FKs right.
