# 🏏 Turf Double-Booking Detector (SQL Mini Project)

A small SQLite project that finds, quantifies and **prevents** double bookings at a two-turf box-cricket business.

## The write-up

Our friend Arun runs two box-cricket turfs in Tambaram and Velachery, and he takes bookings over WhatsApp and phone calls, noting them in a spreadsheet. One Saturday evening, two teams arrived at Turf A for the same 7 PM slot. Both had paid advances, both had screenshots, and both were angry. Arun lost a customer, refunded money, and had no idea how often this had happened.

We turned his spreadsheet into a small relational database with three tables: turfs, customers and bookings. The main challenge was defining a "double booking" precisely. Two slots conflict only if each starts before the other ends, so back-to-back bookings (7 to 8 PM, then 8 to 9 PM) are fine. We also learned that cancelled bookings must be excluded, otherwise we would flag false alarms.

Using a self join with that overlap condition, we found three genuine conflicts hidden in just one weekend of data, putting roughly Rs. 2,300 of refunds at risk. We then used a CTE to calculate how many hours were double-sold, a LAG window function to find idle gaps where he could sell extra slots, and a grouped query that showed 6 PM and 7 PM bring in the most revenue.

Detecting problems after they happen is not enough, so the final step was a database trigger that rejects any overlapping confirmed booking at insert time. We tested it by trying to insert a clashing slot, and it failed with a clear error message.

The biggest lesson was that the hard part of SQL is rarely the syntax. It is translating a messy real-world rule, like "what counts as a clash?", into one precise condition. Next steps would be adding a web form and a payments table.

## Concepts used
Self joins · interval-overlap logic · CTEs · window functions (`LAG`) · aggregation · `CHECK` constraints · triggers

## Project structure
| File | Purpose |
|---|---|
| `01_schema.sql` | Creates the `turfs`, `customers`, `bookings` tables |
| `02_data.sql` | Sample weekend data with 3 planted double bookings |
| `03_queries.sql` | Conflict detection, refund exposure, idle gaps, peak hours |
| `04_prevention.sql` | Trigger that blocks overlapping bookings |

## How to run
```bash
sqlite3 turf.db < 01_schema.sql
sqlite3 turf.db < 02_data.sql
sqlite3 turf.db < 03_queries.sql
sqlite3 turf.db < 04_prevention.sql
```

## Sample output (Q1: conflicts found)
| Turf | Customers | Overlap |
|---|---|---|
| Turf A - Tambaram | Arun vs Divya | 19:00 - 20:00 |
| Turf B - Velachery | Arun vs Karthik | 08:30 - 09:00 |
| Turf A - Tambaram | Vignesh vs Lakshmi | 19:30 - 20:00 |

## Ideas to extend
- Add a `payments` table and flag conflicts with advances already paid
- Port the trigger to PostgreSQL using an exclusion constraint
- Build a simple dashboard on top of the queries
