# What is SQL?

**Pre-read for Exercise 1**

## In one sentence

SQL (Structured Query Language) is the standard language used to talk to relational databases: you write statements to **read** data (queries), **add** data, **change** data, and **delete** data.

## Why it matters here

In this exercise you’ll only **read** data using `SELECT`. Later you’ll use `INSERT`, `UPDATE`, `DELETE`. Everything you do with the data in PostgreSQL is done by sending SQL from the terminal (`psql`) or from DBeaver.

## Key idea

- You don’t “click cells” like in a spreadsheet. You describe what you want in text (e.g. “all rows where neighbourhood is Brooklyn, sorted by price”), and the database returns the result.
- SQL is (mostly) the same across PostgreSQL, MySQL, SQL Server, BigQuery, etc. Learning it once transfers to many systems.

## What you’ll do in Exercise 1

You’ll write **queries** — SQL that starts with `SELECT` — to get specific rows and columns from tables that we’ve already created and filled with dummy data.
