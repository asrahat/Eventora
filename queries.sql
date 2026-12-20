-- Eventora · B8A3 · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings


-- Query 1
-- Booking history: every booking with attendee name and event title.
-- INNER JOIN across all three tables, booking ID asc.

SELECT 
    bookings.id AS booking_id,
    users.name AS attendee_name,
    events.id AS event_id,
    events.title AS event_title,
    bookings.tickets_booked,
    bookings.total_price,
    bookings.status 
FROM bookings 
  INNER JOIN users ON bookings.attendee_id = users.id
  INNER JOIN events ON bookings.event_id = events.id 
ORDER BY bookings.id ASC;

-- Query 2
-- Events that have never received any booking.
-- NOT EXISTS checks whether an event has no booking history.

SELECT 
    events.id AS event_id,
    events.title,
    events.category
FROM events
WHERE NOT EXISTS (
  SELECT 1 FROM bookings 
  WHERE bookings.event_id = event_id
)
ORDER BY events.id ASC;

-- Query 3
-- Available tech events starting on or after February 1, 2027, 09:00 AM.
-- Events with no available seats are excluded.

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

-- Query 4
-- Ticket sales and revenue from events with more than two confirmed bookings.
-- WHERE filters confirmed bookings before grouping.
-- HAVING keeps groups with more than two confirmed bookings.
-- Grouping by event ID keeps events with identical titles separate.

SELECT events.id AS event_id,
events.title,
COUNT(bookings.id) AS confirmed_bookings,
SUM(bookings.tickets_booked) AS tickets_sold,
SUM(bookings.total_price) AS revenue
FROM events
INNER JOIN bookings ON events.id = bookings.event_id
WHERE bookings.status = 'confirmed'
GROUP BY events.id, events.title
HAVING COUNT(bookings.id) > 2
ORDER BY revenue DESC, events.id ASC;





