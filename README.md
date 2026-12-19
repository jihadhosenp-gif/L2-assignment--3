# EventHive – Database Design & SQL Queries

## About the Project

EventHive is an Event Management and Ticket Booking Database System.

This project is created using PostgreSQL. It stores user information, event details, and ticket booking information.

## Technologies Used

- PostgreSQL
- SQL
- Mermaid (ER Diagram)

## Database Setup

### 1. Create Database

```sql
CREATE DATABASE eventhive_db;
```

### 2. Create Updated_at Function

This function automatically updates the `updated_at` time when any record is changed.

```sql
CREATE OR REPLACE FUNCTION update_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

### 3. Create Triggers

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

**Note:** The three tables must be created before running the trigger code. Table creation code is not included here.

## Database Tables

This project has three tables:

### 1. Users

Stores user information.

- `id` – User ID
- `name` – User name
- `email` – User email
- `password` – Hashed password
- `role` – attendee or organizer
- `created_at` – Creation time
- `updated_at` – Update time

### 2. Events

Stores event information.

- `id` – Event ID
- `title` – Event name
- `description` – Event details
- `category` – Event category
- `event_date` – Event date and time
- `location` – Event location
- `total_seats` – Total seats
- `available_seats` – Available seats
- `price` – Ticket price
- `organizer_id` – Organizer ID
- `created_at` – Creation time
- `updated_at` – Update time

### 3. Bookings

Stores ticket booking information.

- `id` – Booking ID
- `event_id` – Event ID
- `attendee_id` – User ID
- `tickets_booked` – Number of tickets
- `total_price` – Total price
- `status` – confirmed or cancelled
- `created_at` – Creation time
- `updated_at` – Update time

## Relationships

1. One user can organize many events.
2. One user can make many bookings.
3. One event can have many bookings.
4. Users and Events have a many-to-many booking relationship through the Bookings table.

## Main Rules

- Every table has a Primary Key.
- User email must be unique.
- User role can be attendee or organizer.
- Default user role is attendee.
- Event seats must be greater than zero.
- Available seats cannot be negative.
- Ticket price cannot be negative.
- Every event must have an organizer.
- Every booking must have a valid user and event.
- At least one ticket must be booked.
- Booking status can be confirmed or cancelled.
- Confirmed bookings reduce available seats.
- Cancelled bookings restore available seats.
- Organizers cannot book their own events.
- Cancelled bookings are not included in total sales and revenue.

## SQL Queries

This project includes four SQL queries.

### Query 1: Booking History

Shows all bookings with user and event information.

**Used:** INNER JOIN, ORDER BY

### Query 2: Events Without Bookings

Shows events that have never been booked.

**Used:** NOT EXISTS, WHERE, ORDER BY

### Query 3: Available Tech Events

Shows available tech events from February 1, 2027.

**Used:** WHERE, AND, ORDER BY

### Query 4: Event Booking Summary

Shows events with more than two confirmed bookings, total tickets sold, and total revenue.

**Used:** WHERE, GROUP BY, HAVING, COUNT, SUM, ORDER BY



## What I Learned

- Creating a PostgreSQL database.
- Working with tables and relationships.
- Using Primary Keys and Foreign Keys.
- Applying database rules and constraints.
- Creating functions and triggers.
- Writing SQL queries.
- Using JOIN, GROUP BY, and HAVING.



**Name:** Your Name

