# Session 10 — Import Flat CSV and Query Raw

**Phase:** 1 | **Estimated time:** 60 min | **Prereqs:** Sessions 1–9 (setup through LIMIT/DISTINCT)

## The one concept

A “flat” CSV is one big table: one row per record, often with repeated text (e.g. same neighborhood name in every row) and mixed or messy values. Importing it into a single PostgreSQL table lets you query it with SQL and see why such design causes redundancy and anomalies — setting up Phase 2’s relational split.

## The problem without it

If you never load real messy data, you won’t see duplicate neighborhood names, inconsistent spellings, or columns that really represent multiple concepts. Querying the flat table makes the pain visible so normalization and decomposition in Phase 2 feel necessary.

## Step-by-step build

1. **Get the dataset.** NYC Open Data — Airbnb listings (example source; use the official NYC Open Data portal and current dataset name):
   - Go to [NYC Open Data](https://data.cityofnewyork.us/) and search for “Airbnb” or “listings.”
   - Or use this direct dataset if still available: [NYC Airbnb Open Data](https://data.cityofnewyork.us/browse?q=airbnb) — download the CSV export.
   - Save as `airbnb_listings.csv` in a folder you can use from DBeaver (e.g. `~/Desktop/` or `~/Downloads/`).

2. **Create a table that matches the CSV.** Open the CSV in a text editor or spreadsheet and note the column headers. Example columns (adjust to match your download):
   - `id`, `name`, `host_id`, `host_name`, `neighbourhood`, `latitude`, `longitude`, `room_type`, `price`, `minimum_nights`, `number_of_reviews`, `last_review`, `reviews_per_month`, `availability_365`
   - Create the table (types chosen for a typical NYC listings CSV; adjust names/types to match your file):

```sql
-- Run in rdbms_phase1. Adjust column names to match your CSV.
CREATE TABLE airbnb_listings (
  id                 bigint,
  name               text,
  host_id            bigint,
  host_name          text,
  neighbourhood      text,
  latitude           double precision,
  longitude          double precision,
  room_type          text,
  price              text,        -- keep as text if CSV has $ or commas; we'll clean later
  minimum_nights     int,
  number_of_reviews  int,
  last_review        date,
  reviews_per_month  numeric(5,2),
  availability_365   int
);
```

3. **Import in DBeaver:** Right-click the table `airbnb_listings` → **Import Data** → choose your CSV. Map columns to the table columns, set date/number formats if needed, then run the import. Or use `COPY` from terminal (path must be absolute and readable by the postgres user):

```bash
psql -h localhost -U $USER -d rdbms_phase1 -c "\COPY airbnb_listings FROM '/Users/mahesh/Desktop/airbnb_listings.csv' WITH (FORMAT csv, HEADER true, NULL '');"
```

   Adjust the path to where you saved the CSV. If the CSV has different columns, create the table to match and use the same column order in COPY.

4. **Observe the mess.** Run:

```sql
SELECT * FROM airbnb_listings LIMIT 5;
```

   Look for: repeated `neighbourhood` and `host_name`, mixed formats in `price` (e.g. `"$100"` or `"100"`), possible NULLs, duplicate-looking rows.

5. **Query raw.** Count rows and distinct neighborhoods:

```sql
SELECT COUNT(*) FROM airbnb_listings;
SELECT COUNT(DISTINCT neighbourhood) FROM airbnb_listings;
SELECT DISTINCT neighbourhood FROM airbnb_listings ORDER BY 1 LIMIT 20;
```

6. **See why “cheapest” is messy.** If `price` is text with symbols:

```sql
SELECT name, price, neighbourhood FROM airbnb_listings ORDER BY price LIMIT 5;
```

   That sorts as text (e.g. `"$100"` before `"$90"`). To get numeric order we’ll need to cast or clean — which we do in the Phase 1 project. For this session, just notice the issue.

## The concept explained

A flat file has one row per observation and often many columns. The same value (e.g. neighbourhood name) is repeated in every row — redundancy. If you change the spelling in one row and not another, you get inconsistency (update anomaly). Adding or deleting a “thing” (e.g. a host) might require adding a full row of listing data (insert/delete anomalies). Putting everything in one table is fine for a quick import and ad‑hoc querying, but Phase 2 will decompose this into tables (e.g. hosts, neighbourhoods, listings) with primary and foreign keys to remove redundancy and enforce consistency.

## Mini project

- **Deliverable:** (1) `airbnb_listings` table created and populated in `rdbms_phase1`. (2) A short note or screenshot: how many rows, how many distinct neighbourhoods, and one example of “mess” (repeated value, weird price format, or NULL).
- **Time:** 30–45 min (including download and column mapping).
- **Scaffold:** Use the CREATE TABLE and COPY/import steps above; then run the COUNT and DISTINCT queries and record the answers.

## Check your understanding

1. Why might sorting by a `price` column stored as text give wrong “cheapest first” results?  
2. What is one kind of “mess” you often see in a flat CSV imported into one table?  
3. What will Phase 2 do with this single flat table?

<details>
<summary>Answers</summary>

1. Text is sorted lexicographically (e.g. “$100” before “$90”), not by numeric value.  
2. Repeated values (redundancy), inconsistent spellings, mixed formats (e.g. price with $ or commas), or many NULLs.  
3. Decompose it into multiple related tables with primary and foreign keys to remove redundancy and enforce referential integrity.
</details>

## What's next

You’ll use this flat table in the **Phase 1 Project**: find the top 10 cheapest available listings in Brooklyn using only SQL — which will require WHERE, ORDER BY, LIMIT, and handling `price` (e.g. casting or cleaning). After that, the Phase Review Checklist closes Phase 1 and leads into Phase 2.
