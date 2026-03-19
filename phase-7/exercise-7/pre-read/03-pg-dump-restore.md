# pg_dump and restore

**Pre-read for Exercise 7**

**pg_dump -h localhost -U user -d dbname -F c -f backup.dump** — custom format dump. **pg_restore -d newdb backup.dump** — restore. Use for daily backups; store dumps off-server. Point-in-time recovery (PITR) uses WAL archiving; for this exercise, a single pg_dump/restore is enough.
