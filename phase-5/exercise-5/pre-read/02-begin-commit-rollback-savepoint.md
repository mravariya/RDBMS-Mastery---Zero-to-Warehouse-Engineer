# BEGIN, COMMIT, ROLLBACK, SAVEPOINT

**Pre-read for Exercise 5**

**BEGIN** (or START TRANSACTION): start a transaction. **COMMIT:** make all changes permanent. **ROLLBACK:** undo all changes since BEGIN. **SAVEPOINT name:** mark a point; **ROLLBACK TO name:** undo to that point but stay in the transaction. For a transfer: BEGIN → deduct A → add B → COMMIT; if anything fails, ROLLBACK so money is never lost or created.
