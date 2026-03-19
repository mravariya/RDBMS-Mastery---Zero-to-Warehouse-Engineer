# Migrations

**Pre-read for Exercise 7**

**Migration:** Versioned schema change (e.g. add column, create table) applied in order. Tools: Flyway, Liquibase, or plain SQL scripts with a version table. Example: V001__create_orders.sql, V002__add_status_column.sql. Always test on a copy before production; migrations should be repeatable or check-before-apply (IF NOT EXISTS).
