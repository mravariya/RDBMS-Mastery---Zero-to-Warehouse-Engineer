# dbt and pipeline

**Pre-read for Exercise 8**

**dbt:** Transforms data in the warehouse using SQL. You write models (SELECTs) that build tables/views; dbt runs them in dependency order. Raw → staging → mart (star). **Pipeline:** Ingest raw CSV (e.g. load to BigQuery), run dbt to build star schema, then run final SQL for the report. Capstone: CSV → BigQuery → dbt models → analyst SQL.
