# Challenge 1 — Transfer function

**Goal:** Write a SQL function or a script that transfers amount from account A to account B. Use BEGIN; UPDATE accounts SET balance = balance - amount WHERE id = A; UPDATE accounts SET balance = balance + amount WHERE id = B; COMMIT; (and ROLLBACK on error). Prove total balance across accounts is unchanged before and after. Deliverable: .sql with transaction block.
