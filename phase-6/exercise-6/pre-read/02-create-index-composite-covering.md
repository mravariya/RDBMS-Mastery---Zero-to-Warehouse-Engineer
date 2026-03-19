# CREATE INDEX, composite, covering

**Pre-read for Exercise 6**

**CREATE INDEX idx_name ON table (col);** — single-column index. **Composite:** ON table (a, b) — useful when you filter or sort by both. **Covering index (INCLUDE):** index includes extra columns so the query can be satisfied from the index only (index-only scan). Don’t over-index: indexes speed reads but slow writes and use space.
