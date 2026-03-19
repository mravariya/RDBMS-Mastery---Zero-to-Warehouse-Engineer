# Database vs spreadsheet

**Pre-read for Exercise 1**

## When a spreadsheet is enough

- Small data (hundreds or a few thousand rows).
- One person editing, no need for strict rules.
- Ad‑hoc analysis, one-off reports.

## When you need a database

- **Larger data** — thousands to millions of rows; databases are built for this.
- **Many users** — several people or apps reading/writing at once without overwriting each other.
- **Rules and structure** — types (number vs text), required values, relationships between tables (e.g. “every order must have a customer”). Spreadsheets don’t enforce these.
- **Reusable queries** — save SQL and run it again; no copying formulas by hand.

## What we’re doing in Exercise 1

We use a **relational database** (PostgreSQL). Data lives in **tables** (like sheets), with **rows** and **columns**. You ask for data with SQL instead of scrolling or filtering by hand. Later you’ll see how splitting data into multiple related tables (customers, orders, products) avoids the mess you get when everything is in one big flat sheet.
