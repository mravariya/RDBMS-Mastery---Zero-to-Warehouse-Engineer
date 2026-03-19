# Isolation levels

**Pre-read for Exercise 5**

**Read Uncommitted / Read Committed / Repeatable Read / Serializable:** control what one transaction can see of another’s uncommitted or committed data. **Dirty read:** seeing uncommitted data. **Phantom read:** new rows appearing in a second query. PostgreSQL default is Read Committed; use Repeatable Read or Serializable for stricter guarantees. Exercise: run two sessions and show dirty or phantom read (or their absence).
