# EventHive – Database Design & SQL Queries

**Batch 8 | Assignment 3 | PostgreSQL**

## Project Overview

EventHive is a simple event booking database system designed using PostgreSQL. The main goal of this project is to manage users, events, and ticket bookings while maintaining proper relationships and data consistency.

In this assignment, I designed a relational database, created the required tables, established relationships using primary and foreign keys, and wrote SQL queries to generate useful reports about event bookings, available seats, and ticket revenue.

## Technologies Used

- PostgreSQL
- SQL
- ERD (Entity Relationship Diagram)
- diagrams.net / draw.io

## Database Structure

I created three main tables:

### 1. Users

This table stores user account information.

- User ID
- Name
- Email
- Password
- Role (attendee / organizer)
- Created At
- Updated At

### 2. Events

This table stores event information.

- Event ID
- Title
- Description
- Category
- Event Date
- Location
- Total Seats
- Available Seats
- Ticket Price
- Organizer ID
- Created At
- Updated At

### 3. Bookings

This table stores ticket booking information.

- Booking ID
- Event ID
- Attendee ID
- Tickets Booked
- Total Price
- Booking Status
- Created At
- Updated At

## Relationships

I established the following relationships between the tables:

- One user can organize multiple events.
- One user can make multiple bookings.
- One event can have multiple bookings.
- Users and events have a many-to-many relationship through the bookings table.

## Business Rules Implemented

- Email addresses must be unique.
- User roles are limited to `attendee` and `organizer`.
- Every event must belong to an organizer.
- Event capacity must be positive.
- Available seats cannot be negative or exceed total seats.
- Ticket prices cannot be negative.
- Every booking must contain at least one ticket.
- Booking status can only be `confirmed` or `cancelled`.
- Confirmed bookings reduce available seats.
- Cancelled bookings restore available seats.
- Cancelled booking records remain in the database.
- Booking totals preserve the ticket price at the time of booking.
- The `updated_at` field is refreshed whenever a record changes.

## SQL Queries

I prepared four SQL reports as required by the assignment.

### Query 1: Booking History

Used `INNER JOIN` to retrieve booking information along with attendee names and event titles.

### Query 2: Events with No Booking History

Used `NOT EXISTS` to find events that have never received any booking, including the distinction between no booking history and cancelled bookings.

### Query 3: Available Tech Events

Used `WHERE`, `AND`, and `ORDER BY` to find upcoming tech events with available seats after the specified date and time.

### Query 4: Ticket Sales and Revenue

Used `WHERE`, `GROUP BY`, `HAVING`, `COUNT`, and `SUM` to calculate confirmed bookings, tickets sold, and revenue for qualifying events.

## Challenges Faced and Solutions

### 1. Maintaining Available Seats

**Problem:** I needed to ensure that available seats decrease when a booking is confirmed and increase when a booking is cancelled. I also needed to prevent bookings when there are not enough seats.

**Solution:** I used PostgreSQL functions and triggers to manage seat availability and validate booking operations.

### 2. Handling Cancelled Bookings

**Problem:** Cancelled bookings should remain in booking history, but they must not contribute to ticket sales or revenue.

**Solution:** I kept cancelled bookings in the database and used a status condition to exclude them from sales and revenue calculations.

### 3. Preserving Original Booking Price

**Problem:** If an event's ticket price changes later, previous booking totals should not change.

**Solution:** I stored the calculated total price directly in the bookings table when a booking was created.

### 4. Finding Events Without Booking History

**Problem:** An event with cancelled bookings should not be treated as an event that never received a booking.

**Solution:** I used `NOT EXISTS` to check whether any booking record exists for an event, regardless of its current status.

### 5. Calculating Revenue Correctly

**Problem:** Cancelled bookings should not affect revenue, and events with the same title must be reported separately.

**Solution:** I filtered confirmed bookings and grouped the results using both event ID and title.

## Project Learning Outcomes

Through this assignment, I improved my understanding of:

- Relational database design.
- Primary keys and foreign keys.
- One-to-many and many-to-many relationships.
- PostgreSQL constraints and data validation.
- SQL JOIN operations.
- Subqueries and `NOT EXISTS`.
- Aggregate functions such as `COUNT()` and `SUM()`.
- `GROUP BY` and `HAVING`.
- PostgreSQL functions and triggers.
- Database consistency and business rules.

## Project Files

```text
B8A3-EventHive/
├── queries.sql
└── README.md
```

## Conclusion

This assignment helped me understand how to design a relational database and apply SQL concepts to real-world business requirements.

I learned that database design is not only about creating tables. It is also about maintaining data integrity, handling relationships correctly, and making sure business rules are followed even when the data changes.

**Thank you!**  