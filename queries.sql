-- This SQL query is mainly used to find out who booked which event, how many tickets they booked, and how much money they paid, providing a complete booking summary.
-- Requirement :- 1
SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings b
INNER JOIN users  u ON u.id = b.attendee_id
INNER JOIN events e ON e.id = b.event_id
ORDER BY b.id ASC;



--I found the IDs of events that have never been booked and sorted them in ascending order.
-- Requirement :- 2
SELECT
  e.id AS event_id,
  e.title,
  e.category
FROM events e
WHERE NOT EXISTS (
  SELECT 1
  FROM bookings b
  WHERE b.event_id = e.id
)
ORDER BY e.id ASC;



-- I filtered the events by selecting the tech category, ensuring at least one seat is available, and checking that events start on or after the specified date and time
-- Requirement :- 3
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM events
WHERE category = 'tech'
  AND available_seats >= 1
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC;


-- I sorted the events by revenue in descending order (highest to lowest). If two events have the same revenue, I sorted them by event ID in ascending order (smallest to largest).
-- Requirement :- 4
SELECT
  e.id AS event_id,
  e.title,
  COUNT(b.id) AS confirmed_bookings,
  SUM(b.tickets_booked) AS tickets_sold,
  SUM(b.total_price) AS revenue
FROM events e
INNER JOIN bookings b ON b.event_id = e.id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, e.id ASC;




