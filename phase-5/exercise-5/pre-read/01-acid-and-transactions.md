# ACID and transactions

**Pre-read for Exercise 5**

**Transaction:** A logical unit of work; either all of it commits or none of it. **Atomicity:** All or nothing. **Consistency:** Constraints hold before and after. **Isolation:** Concurrent transactions don’t see each other’s uncommitted changes in a way that breaks the rules. **Durability:** Once committed, data survives crashes. Transactions are the mechanism that gives you ACID.
