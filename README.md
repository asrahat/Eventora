# Eventora – Event Management Database

## 1. Project Overview

Eventora is a simple event management database built with PostgreSQL. It is designed to store and manage information about users, events, and bookings.

The database has three main tables: `users`, `events`, and `bookings`.

Users can organize events, and attendees can book tickets for available events. Each booking is connected to a user and an event, making it easier to keep track of booking details.

The main goal of this project is to practice relational database design, table relationships, constraints, and SQL queries using PostgreSQL.

## 2. Design Considerations

While designing the database, I focused on keeping the data organized and maintaining proper relationships between the tables.

Some important decisions made during the design are:

- Used `SERIAL` for auto-generating ID values.
- Added Primary Keys to uniquely identify records in each table.
- Used Foreign Keys to connect the related tables.
- Added `NOT NULL` constraints to fields that require a value.
- Used a `UNIQUE` constraint on the user email to prevent duplicate email addresses.
- Added `CHECK` constraints to validate values such as ticket prices, seat availability, and booking status.
- Used `DEFAULT` values for fields such as user role and booking status.
- Added `created_at` and `updated_at` columns to keep track of record creation and modification times.
- Used a trigger to automatically update the `updated_at` value when a record is modified.

For bookings, I kept `total_price` as a separate column so that the booking can retain its original price even if the event ticket price changes later.

## 3. Table Details

The database contains three tables.

### 3.1 users

This table stores information about users who can organize events or book tickets.

| Column | Data Type | Description |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(100) | User's name |
| email | VARCHAR(255) | Unique email address |
| password_hash | TEXT | Hashed password |
| role | VARCHAR(20) | User role (attendee or organizer) |
| created_at | TIMESTAMPTZ | Record creation time |
| updated_at | TIMESTAMPTZ | Last update time |

### 3.2 events

This table stores information about events created by organizers.

| Column | Data Type | Description |
|---|---|---|
| id | SERIAL | Primary Key |
| title | VARCHAR(200) | Event title |
| description | TEXT | Event description |
| category | VARCHAR(100) | Event category |
| event_date | TIMESTAMPTZ | Event date and time |
| location | VARCHAR(255) | Event location |
| total_seats | INTEGER | Total available seats |
| available_seats | INTEGER | Remaining seats |
| price | NUMERIC(10,2) | Ticket price |
| organizer_id | INTEGER | Foreign Key referencing users |
| created_at | TIMESTAMPTZ | Record creation time |
| updated_at | TIMESTAMPTZ | Last update time |

### 3.3 bookings

This table stores ticket booking information.

| Column | Data Type | Description |
|---|---|---|
| id | SERIAL | Primary Key |
| event_id | INTEGER | Foreign Key referencing events |
| attendee_id | INTEGER | Foreign Key referencing users |
| tickets_booked | INTEGER | Number of tickets booked |
| total_price | NUMERIC(10,2) | Total booking amount |
| status | VARCHAR(20) | Booking status (confirmed or cancelled) |
| created_at | TIMESTAMPTZ | Record creation time |
| updated_at | TIMESTAMPTZ | Last update time |

## 4. Table Relationships

The database uses Primary Keys and Foreign Keys to establish relationships between the three tables.

The relationships are:

1. **Users and Events (One-to-Many):** One user can organize multiple events, but each event belongs to one organizer.

2. **Users and Bookings (One-to-Many):** One user can make multiple bookings, but each booking belongs to one attendee.

3. **Events and Bookings (One-to-Many):** One event can receive multiple bookings, but each booking is associated with one event.

The `bookings` table connects users and events. Therefore, users and events have a Many-to-Many relationship through the bookings table.

These relationships help maintain data consistency and avoid unnecessary duplication.

## 5. Entity Relationship Diagram (ERD)

The following diagram shows the relationships between the three tables.

**ERD Link:** [View Eventora ERD](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=ERD_EVENT.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1kiymfCUSCCqSBUFX_T1rVrGJjVUKlrpU%26export%3Ddownload)

The ERD shows how the users, events, and bookings tables are connected through their Primary Keys and Foreign Keys.

## 6. Query Explanations

Four SQL queries were written to retrieve useful information from the database.

### Query 1: Booking History

This query retrieves booking information along with the attendee's name and event details.

It uses `INNER JOIN` to combine the three tables: `users`, `events`, and `bookings`.

Both confirmed and cancelled bookings are included in the result.

### Query 2: Events with No Booking History

This query finds events that have never received any bookings.

It uses `NOT EXISTS` to check whether an event has any related records in the bookings table.

An event with only cancelled bookings is not included because it still has booking history.

### Query 3: Available Tech Events

This query retrieves available technology events that meet the specified date condition.

It uses `WHERE` to filter events by category, available seats, and event date.

`ORDER BY` is used to arrange the events by their date in ascending order.

### Query 4: Ticket Sales and Revenue

This query calculates the number of confirmed bookings, tickets sold, and total revenue for each event.

It uses:

- `WHERE` to include only confirmed bookings.
- `GROUP BY` to group bookings by event.
- `COUNT()` to count confirmed bookings.
- `SUM()` to calculate tickets sold and total revenue.
- `HAVING` to show only events with more than two confirmed bookings.
- `ORDER BY` to sort the results by revenue.

## 7. Viva Video

The viva video covers the main database concepts used in this project.

Topics discussed:

1. Primary Keys and their importance.
2. Foreign Keys and referential integrity.
3. Difference between WHERE and HAVING.
4. Difference between INNER JOIN and LEFT JOIN.

**Viva Video Link:** [Watch Viva Video](https://drive.google.com/drive/folders/1YwWLmzLz4sSLgv9TZFGyE7-S0nnujNzY?usp=sharing)

## 8. Conclusion

Working on Eventora helped me understand how to design a relational database using PostgreSQL.

Through this project, I practised creating tables, defining Primary Keys and Foreign Keys, applying constraints, establishing relationships, and writing SQL queries using JOIN, WHERE, GROUP BY, HAVING, and aggregate functions.

It also helped me understand how different tables work together to store and retrieve information in a structured way.