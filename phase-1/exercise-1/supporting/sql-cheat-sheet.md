# SQL cheat sheet — Exercise 1

PostgreSQL 16. Use database `rdbms_phase1`.

## Connect (terminal)

```bash
psql -h localhost -U $USER -d rdbms_phase1
```

## SELECT

```sql
SELECT * FROM table_name;
SELECT col1, col2 FROM table_name;
SELECT col1, col2 / 100.0 AS alias_name FROM table_name;
```

## WHERE

```sql
WHERE col = 'value'
WHERE col > 10
WHERE col IS NULL
WHERE col IS NOT NULL
WHERE col = 'a' AND other > 0
WHERE col = 'a' OR col = 'b'
```

## ORDER BY

```sql
ORDER BY col ASC
ORDER BY col DESC
ORDER BY col1 ASC, col2 DESC
```

## LIMIT / OFFSET

```sql
LIMIT 10
LIMIT 5 OFFSET 10
```

## DISTINCT

```sql
SELECT DISTINCT col FROM table_name;
SELECT DISTINCT col1, col2 FROM table_name;
```

## Types (for casting)

```sql
'123'::int
'19.99'::numeric
some_text_col::numeric
```

## Useful psql commands

- `\dt` — list tables  
- `\d table_name` — describe table  
- `\q` — quit  

## One full pattern (filter, sort, limit)

```sql
SELECT col1, col2
FROM table_name
WHERE condition
ORDER BY col ASC
LIMIT 10;
```
