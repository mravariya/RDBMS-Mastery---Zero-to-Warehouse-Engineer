# Schema reference — Exercise 1

All tables live in database **`rdbms_phase1`**. Create and load them using the scripts in `scripts/`.

---

## fruits

| Column       | Type | Description                    |
|-------------|------|--------------------------------|
| name        | text | Fruit name                     |
| color       | text | Color                          |
| price_cents | int  | Price in cents (can be NULL)   |

**Seed rows:** 10 (includes one NULL price).

---

## products

| Column     | Type         | Description              |
|------------|--------------|--------------------------|
| id         | int          | Product id               |
| name       | text         | Product name             |
| price      | numeric(10,2)| Price (can be NULL)      |
| available  | boolean      | In stock / available     |
| created_at | date         | When added               |

**Seed rows:** 5.

---

## events

| Column      | Type    | Description        |
|-------------|---------|--------------------|
| id          | int     | Event id           |
| title       | text    | Event title        |
| happened_on | date    | Date of event      |
| is_active   | boolean | Still active flag  |

**Seed rows:** 5.

---

## airbnb_sample

| Column           | Type    | Description                    |
|------------------|---------|--------------------------------|
| id               | bigint  | Listing id                     |
| name             | text    | Listing name                   |
| neighbourhood    | text    | e.g. Brooklyn, Manhattan       |
| room_type        | text    | Private room, Entire home, etc.|
| price            | text    | Price (stored as text)         |
| minimum_nights   | int     | Min stay                       |
| availability_365 | int     | Days available in the year      |

**Seed rows:** 15 (Brooklyn, Manhattan, Queens). Use numeric conversion for “cheapest” ordering.
