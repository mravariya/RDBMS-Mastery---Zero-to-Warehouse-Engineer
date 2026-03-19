# Constraints: CHECK, UNIQUE, NOT NULL, DEFAULT

**Pre-read for Exercise 5**

**CHECK (condition):** row must satisfy condition (e.g. balance >= 0). **UNIQUE:** column(s) must be unique. **NOT NULL:** no NULLs. **DEFAULT:** value when not specified on INSERT. Use them to keep data valid; the DB rejects invalid inserts/updates. For bank accounts: CHECK (balance >= 0), and do transfers in a transaction so total money is preserved.
