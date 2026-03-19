# Challenge 6 — Flat file queries

**Table:** `airbnb_sample`  
**Goal:** Query a flat table with text price and multiple neighbourhoods; practice filtering and sorting.

## Tasks

1. **All Brooklyn listings**  
   Return `name`, `neighbourhood`, `room_type`, and `price` for rows where `neighbourhood` is `'Brooklyn'`.

2. **Available only**  
   Return the same columns for Brooklyn listings where `availability_365` is greater than 0 (available at least one day in the year).

3. **Distinct neighbourhoods**  
   Return all distinct values of `neighbourhood` from `airbnb_sample`, ordered by `neighbourhood`.

4. **Distinct room types in Brooklyn**  
   Return distinct `room_type` values where `neighbourhood` is `'Brooklyn'`, ordered by `room_type`.

5. **Sort by price (careful)**  
   Return `name`, `price`, `neighbourhood` for all rows, ordered by `price` ascending. Run the query and look at the order. In a comment, note why the order might look wrong (e.g. "38" before "85" but "150" before "95"). This is because `price` is stored as text.

## Hints

- `availability_365 > 0` means “available at least one day.”
- For (5), we’re not fixing the type yet — just observing that text sort is not numeric. In the next challenge we’ll use a numeric expression for “cheapest.”

## Deliverable

A `.sql` file with the five queries and a short comment for (5). Count Brooklyn rows and distinct neighbourhoods to verify.

## Solution

See [../solutions/solution-06-flat-file-queries.sql](../solutions/solution-06-flat-file-queries.sql).
