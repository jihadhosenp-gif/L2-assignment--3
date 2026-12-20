# EventHive – Event Management & Ticket Booking System

> **Assignment 3 – Database Design & SQL Queries**  
> A PostgreSQL database project for managing events and ticket bookings.

## Project Overview

EventHive is a PostgreSQL database project for an event management and ticket booking system.

It stores user, event, and booking information. It also helps find booking history, events without bookings, available tech events, and booking reports.

The project uses three related tables and four SQL queries.

---

## Design Considerations

- The database has three tables: users, events, and bookings.
- One user can organize multiple events.
- One user can make multiple bookings.
- One event can have multiple bookings.
- User roles are attendee and organizer.
- Booking status can be confirmed or cancelled.
- An organizer cannot book their own event.
- Confirmed bookings reduce available seats.
- Cancelled bookings restore available seats.
- Booking price is saved at booking time and does not change if the event price changes later.
- Passwords are stored as hashed values.
- Every table has `created_at` and `updated_at` timestamps.
- Triggers automatically update the `updated_at` field.

---

## Database Setup

### 1. Create Database

```sql
CREATE DATABASE eventhive_db;
```

### 2. Connect to Database

```sql
\c eventhive_db
```

### 3. Create Updated_at Function

This function automatically updates the `updated_at` field when a record changes.

```sql
CREATE OR REPLACE FUNCTION update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

### 4. Create Triggers

These triggers update the `updated_at` field in all three tables.

```sql
CREATE TRIGGER users_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER events_updated_at
BEFORE UPDATE ON events
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();

CREATE TRIGGER bookings_updated_at
BEFORE UPDATE ON bookings
FOR EACH ROW
EXECUTE FUNCTION update_timestamp();
```

**Note:** The three tables must be created before running the trigger code.

---

## Database Tables

### 1. Users Table

Stores user information.

**Attributes:**

- `id` – Primary Key, auto-generated
- `name` – User name (required)
- `email` – Unique email (required)
- `password` – Hashed password (required)
- `role` – attendee or organizer (default: attendee)
- `created_at` – Creation time
- `updated_at` – Last update time

### 2. Events Table

Stores event information.

**Attributes:**

- `id` – Primary Key, auto-generated
- `title` – Event title (required, not unique)
- `description` – Event details (required)
- `category` – Event category (required)
- `event_date` – Event date and time
- `location` – Event location
- `total_seats` – Total seats (greater than 0)
- `available_seats` – Available seats (0 to total seats)
- `price` – Ticket price (0 or more)
- `organizer_id` – Foreign Key referencing Users
- `created_at` – Creation time
- `updated_at` – Last update time

### 3. Bookings Table

Stores ticket booking information.

**Attributes:**

- `id` – Primary Key, auto-generated
- `event_id` – Foreign Key referencing Events
- `attendee_id` – Foreign Key referencing Users
- `tickets_booked` – Number of tickets (at least 1)
- `total_price` – Total booking price
- `status` – confirmed or cancelled (default: confirmed)
- `created_at` – Creation time
- `updated_at` – Last update time

---

## Table Relationships

| Relationship | Type | Meaning |
|---|---|---|
| Users → Events | 1:N | One user can organize many events. |
| Users → Bookings | 1:N | One user can make many bookings. |
| Events → Bookings | 1:N | One event can have many bookings. |
| Users ↔ Events | M:N | Users can book many events through the Bookings table. |

---

## ERD (Entity Relationship Diagram)

The ERD shows the three tables and how they are connected through Primary Keys and Foreign Keys.

**ERD Link:** Add your ER Diagram link here.

---

## queries.sql Explanation

The `queries.sql` file contains four SQL queries.

### Query 1: INNER JOIN

**Requirement:**

Show all bookings with the user's name and event information, including cancelled bookings.

**Explanation:**

INNER JOIN connects the bookings table with users and events.

It shows booking ID, user name, event title, tickets, total price, and booking status.

ORDER BY sorts the results by booking ID.

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never been booked.

**Explanation:**

NOT EXISTS checks whether an event has any booking record.

If an event has no booking history, it appears in the result.

Cancelled bookings also count as booking history.

### Query 3: WHERE

**Requirement:**

Find tech events with available seats that start on or after February 1, 2027, at 09:00 (+06:00).

**Explanation:**

WHERE checks the event category, available seats, and event date.

AND combines the conditions.

ORDER BY sorts events by date and event ID.

### Query 4: GROUP BY and HAVING

**Requirement:**

Find events with more than two confirmed bookings and show the number of bookings, tickets sold, and total revenue.

**Explanation:**

WHERE selects only confirmed bookings.

GROUP BY groups bookings by event.

COUNT calculates the number of bookings.

SUM calculates total tickets and revenue.

HAVING shows events with more than two confirmed bookings.

ORDER BY sorts events by revenue from highest to lowest.

---

## Key Features

- Three-table database design.
- Primary Keys and Foreign Keys.
- Unique and CHECK constraints.
- Automatic timestamps using triggers.
- Event and ticket booking management.
- Booking history.
- Four SQL queries using JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM.



---

## Conclusion

EventHive shows how PostgreSQL can be used to manage users, events, and ticket bookings.

Through this project, I learned about database design, table relationships, constraints, triggers, and SQL queries.

---

