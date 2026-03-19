# Challenge 4 — Window RANK

**Goal:** For each customer, rank their orders by total order value (highest first). Return customer_id, order_id, order_total, and rank (1, 2, 3 per customer). Use RANK() OVER (PARTITION BY customer_id ORDER BY order_total DESC). Deliverable: one SELECT with window function.
