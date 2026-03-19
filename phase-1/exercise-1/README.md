# Exercise 1 — SQL foundations (Phase 1)

**Estimated time:** 2–4 hours (depending on how many challenges you do)  
**Prerequisites:** Phase 1 Sessions 1–4 (Homebrew, PostgreSQL 16, DBeaver, connected to `rdbms_phase1`)

## How to use this folder

1. **Pre-read** — Read the materials in `pre-read/` before writing any SQL. They explain concepts you’ll use in the challenges.
2. **Setup** — Run the scripts in `scripts/` to create the database schema and load dummy data (see `scripts/README.md`).
3. **Challenges** — Work through the tasks in `challenges/` in order. Write your SQL in your own files or in DBeaver.
4. **Solutions** — After attempting each challenge, compare with `solutions/`. Try not to peek until you’ve tried.
5. **Supporting** — Use `supporting/` for schema reference, cheat sheets, and glossary.

## Folder structure

```
exercise-1/
├── README.md                 ← You are here
├── pre-read/                 ← Read first (concepts and context)
├── challenges/               ← Tasks to complete (ordered)
├── solutions/                ← Official solutions (check after trying)
├── scripts/                  ← Schema + dummy data (run to set up)
└── supporting/               ← Schema reference, cheat sheet, glossary
```

## Suggested order

| Step | What | Where |
|------|------|--------|
| 1 | Pre-read (all) | `pre-read/` |
| 2 | Create DB + load data | `scripts/` |
| 3 | Challenge 1 → 7 | `challenges/` |
| 4 | Compare with solutions | `solutions/` |
| 5 | Use schema/cheat sheet as needed | `supporting/` |

## Database

All exercises use the database **`rdbms_phase1`** and tables created by the scripts:

- `fruits` — simple table for SELECT, WHERE, ORDER BY, NULLs
- `products` — for data types and expressions
- `events` — for extra practice
- `airbnb_sample` — small flat table for Brooklyn-style challenges

Run the scripts once; then you can re-run them to reset data if needed.

## After Exercise 1

You should be comfortable with: SELECT, WHERE, ORDER BY, NULL handling, basic types, LIMIT, DISTINCT, and querying a flat table. Move on to Phase 1 Session 10 (real CSV import) and the Phase 1 Project when ready.
