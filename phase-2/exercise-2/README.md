# Exercise 2 — Flat file to relational design (Phase 2)

**Estimated time:** 3–5 hours  
**Prerequisites:** Phase 1 complete (including Exercise 1). You can run SQL and understand flat tables.

## How to use this folder

1. **Pre-read** — Read materials in `pre-read/` (redundancy, anomalies, ER, PKs, FKs).
2. **Setup** — Run scripts in `scripts/` to create the flat table and (optionally) the normalized schema.
3. **Challenges** — Do tasks in `challenges/` in order.
4. **Solutions** — Check `solutions/` after attempting each challenge.
5. **Supporting** — Use `supporting/` for schema reference and glossary.

## Folder structure

```
exercise-2/
├── README.md
├── pre-read/
├── challenges/
├── solutions/
├── scripts/
├── supporting/
└── my-solutions/
```

## Database

Use database **`rdbms_phase2`** (create it first: `CREATE DATABASE rdbms_phase2;`). Scripts create a flat `sales_flat` table and normalized tables: `customers`, `products`, `orders`, `order_items` with PKs and FKs.

## After Exercise 2

You can decompose a flat table into 3+ tables, define PKs/FKs, and explain referential integrity errors when deleting a customer who has orders.
