# GRANT and REVOKE

**Pre-read for Exercise 7**

**GRANT SELECT ON table TO role;** — allow role to SELECT. **GRANT ALL ON DATABASE db TO role;** — grant on database. **REVOKE** removes the privilege. Use GRANT/REVOKE to give each role only what it needs. Example: GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only;
