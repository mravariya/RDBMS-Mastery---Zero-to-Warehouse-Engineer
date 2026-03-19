# Redundancy and anomalies

**Pre-read for Exercise 2**

## Redundancy

In a flat table, the same fact is repeated in many rows. Example: every order row might contain the same customer name and address. If the customer moves, you must update every row (and might miss one). That’s **redundancy**.

## Anomalies

- **Update anomaly:** Changing one fact (e.g. customer address) requires updating many rows; inconsistent updates leave wrong data.
- **Insert anomaly:** You can’t add a new customer until they have an order (no separate “customer” row).
- **Delete anomaly:** Deleting the last order for a customer can remove the only record of that customer.

Decomposing into separate tables (customers, products, orders, order_items) and linking them with keys removes redundancy and reduces these anomalies.
