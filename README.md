# EventHive: Database Design & SQL Queries

**Batch 8 | Assignment 3 | PostgreSQL**

## About This Project

EventHive is a small event booking database built with PostgreSQL. It keeps track of users, the events they organize, and the tickets other users book for those events.

The part I enjoyed most was making the database enforce the rules by itself, like rejecting a booking when there aren't enough seats, instead of relying on application code to do it.

## Links

- **GitHub repository:** [EventHive-System](https://github.com/Ashikur123del/EventHive-System)
- **ERD (drawSQL):** [EventHive ERD](https://drawsql.app/teams/ashik-7/diagrams/eventhive)
- **Viva videos (Google Drive folder):** [Open folder](https://drive.google.com/drive/folders/16_okHgTljyDOVRSDHkZNLfn9WJDV_LIJ)

### Viva Videos

All four answers are in the Drive folder above.

| Question | Topic | Link |
|---|---|---|
| 1 | Primary Keys | [Watch](https://drive.google.com/drive/folders/16_okHgTljyDOVRSDHkZNLfn9WJDV_LIJ) |
| 2 | Foreign Keys | [Watch](https://drive.google.com/drive/folders/16_okHgTljyDOVRSDHkZNLfn9WJDV_LIJ) |
| 3 | WHERE vs HAVING | [Watch](https://drive.google.com/drive/folders/16_okHgTljyDOVRSDHkZNLfn9WJDV_LIJ) |
| 4 | INNER JOIN vs LEFT JOIN | [Watch](https://drive.google.com/drive/folders/16_okHgTljyDOVRSDHkZNLfn9WJDV_LIJ) |

## Tools Used

- PostgreSQL
- drawSQL (for the ERD)

## Database Structure

There are three tables. Each one has an `id` primary key plus `created_at` and `updated_at` timestamps.

**users:** `id`, `name`, `email` (unique), `password` (hashed), `role` (`attendee` by default, or `organizer`)

**events:** `id`, `title`, `description`, `category`, `date`, `location`, `total_seats`, `available_seats`, `price`, `organizer_id`

**bookings:** `id`, `event_id`, `attendee_id`, `tickets_booked`, `total_price`, `status` (`confirmed` by default, or `cancelled`)

## Relationships

- One user can organize many events (`events.organizer_id` → `users.id`). Each event has exactly one organizer.
- One user can make many bookings (`bookings.attendee_id` → `users.id`). Each booking belongs to one user.
- One event can receive many bookings (`bookings.event_id` → `events.id`). Each booking is for one event.
- Attendance is many-to-many: a user can attend many events, and an event can have many attendees. This is handled through the `bookings` table.

## Business Rules

These are enforced with constraints and triggers in PostgreSQL:

- Emails must be unique.
- Role can only be `attendee` or `organizer`.
- Event capacity must be positive, and available seats must stay between 0 and total seats.
- A new event starts with all its seats available.
- Ticket price can be 0 but never negative.
- A booking needs at least 1 ticket, and status can only be `confirmed` or `cancelled`.
- A booking is rejected if there aren't enough seats.
- A confirmed booking reduces available seats.
- Cancelling a booking gives the seats back, and the record stays in the booking history.
- An organizer cannot book tickets for their own event.
- `total_price` is calculated as tickets × the event price at booking time, so later price changes don't affect old bookings.
- `updated_at` refreshes automatically whenever a row changes.

## SQL Queries

All four queries are in `queries.sql`.

1. **Booking history:** `INNER JOIN` across bookings, users and events. Cancelled bookings are included, ordered by booking ID.
2. **Events with no booking history:** `NOT EXISTS`. I don't filter on status, because an event with only cancelled bookings still has booking history.
3. **Available tech events:** `WHERE`, `AND` and `ORDER BY`, using the fixed cutoff `2027-02-01 09:00:00+06`.
4. **Ticket sales and revenue:** `WHERE`, `GROUP BY`, `HAVING`, `COUNT` and `SUM`. Only confirmed bookings count, and only events with more than two of them appear. Sorted by revenue (highest first), then event ID.

## Problems I Ran Into

**1. Keeping available seats correct.**
Seats had to go down on a confirmed booking, come back on a cancellation, and the booking had to fail if there weren't enough. I solved this with PostgreSQL functions and triggers on the `bookings` table.

**2. Cancelled bookings.**
They must stay in the history but not count toward sales or revenue. I kept the rows and filtered with `status = 'confirmed'` in the sales query.

**3. Keeping the original price.**
If an event's price changes later, old totals shouldn't change. The total is calculated once when the booking is created and stored in `bookings`.

**4. Events that were never booked.**
An event with only cancelled bookings is not "never booked". `NOT EXISTS` checks for any booking row regardless of status, which handles this.

**5. Revenue per event.**
Two events can share a title, so I grouped by both `e.id` and `e.title` to keep them separate.

## How to Run

1. Create the database: `CREATE DATABASE eventhive;` and connect to it.
2. Run `schema.sql` to create the tables and triggers and insert the sample data (10 rows per table).
3. Run `queries.sql` to see the four reports.

## Project Files

```text
EventHive-System/
├── queries.sql
└── README.md
```

## What I Learned

- Designing tables and relationships with primary and foreign keys
- Using constraints and triggers to protect data
- The difference between `INNER JOIN` and `LEFT JOIN`, and between `WHERE` and `HAVING`
- Using `NOT EXISTS`, `COUNT`, `SUM` and `GROUP BY` for real reports

Before this assignment I thought database design was just making tables. Now I see that most of the work is making sure the data stays correct even when it changes.

Thank you!