# Phase 1 Project — Top 10 Cheapest Available Listings in Brooklyn

**Phase:** 1 | **Estimated time:** 60–90 min | **Prereqs:** All Phase 1 sessions (1–10)

## Goal

Using **only SQL** on the `airbnb_listings` table you imported in Session 10, produce the **top 10 cheapest available listings in Brooklyn**.

“Available” will be interpreted using the `availability_365` column (or similar in your dataset): e.g. only rows where `availability_365 > 0` (or where the column indicates the listing is bookable). If your CSV has a different “available” column, use that. “Brooklyn” means `neighbourhood` (or equivalent) equals `'Brooklyn'` (match the exact string in your data). “Cheapest” means lowest numeric price.

## Deliverable

1. A single `.sql` file that runs in `rdbms_phase1` and returns exactly 10 rows: the 10 cheapest available Brooklyn listings, with at least listing name, neighbourhood, price, and any column that shows availability.
2. A short note or screenshot of the query result.

## Hints (try yourself first)

- Filter: `WHERE neighbourhood = 'Brooklyn'` (or the exact neighbourhood name in your data).
- Availability: e.g. `AND availability_365 > 0` (adjust to your column name and meaning).
- Price: if `price` is stored as text (e.g. `"$95"`), you must convert to number. In PostgreSQL you can use something like `NULLIF(REGEXP_REPLACE(price, '[^0-9.]', '', 'g'), '')::numeric` to strip non-numeric characters and cast, or a simpler pattern if your format is consistent. Handle NULLs so they don’t break ordering.
- Order: `ORDER BY <numeric_price> ASC`.
- Limit: `LIMIT 10`.
- Final SELECT: include columns that make the result readable (e.g. `name`, `neighbourhood`, `price`, `room_type`, `availability_365`).

## Starter scaffold (fill in the gaps)

```sql
-- Phase 1 Project: Top 10 cheapest available listings in Brooklyn
-- Database: rdbms_phase1

-- Example shape (adjust column names and price cleaning to your table):
SELECT
  name,
  neighbourhood,
  price,
  room_type,
  availability_365
  -- add a computed numeric price if needed, e.g. for ordering only
FROM airbnb_listings
WHERE neighbourhood = 'Brooklyn'
  AND availability_365 > 0
  AND price IS NOT NULL
  -- and price is not empty / can be cast to number
ORDER BY <numeric_price_expression> ASC
LIMIT 10;
```

Replace `<numeric_price_expression>` with an expression that turns your `price` column into a number (e.g. the REGEXP_REPLACE cast above, or `price::numeric` if the column is already clean numeric).

## What you’re proving

You can: connect to the database, write a SELECT with WHERE (neighbourhood, availability, non-NULL price), order by a numeric price, and limit to 10 rows — and handle real-world mess (text price, NULLs) with the tools from Phase 1.

## After the project

Complete the **Phase 1 Review Checklist** in `phase-1/README.md`. When you can tick every item, you’re ready for Phase 2 — Flat File to Relational Design.
