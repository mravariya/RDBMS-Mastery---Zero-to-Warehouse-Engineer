# Roles and permissions

**Pre-read for Exercise 7**

**Role:** A user or group that can connect and own objects. **Permission:** What a role can do (SELECT, INSERT, UPDATE, DELETE, CREATE, etc.). In PostgreSQL, CREATE ROLE name LOGIN PASSWORD 'p'; then GRANT privileges on database or tables to that role. Separate admin (full), analyst (read/write data), and read_only (SELECT only) for least privilege.
