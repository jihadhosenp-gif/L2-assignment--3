//Query 1: Booking History //


select
    b.id as booking_id,
    u.name as attendee_name,
    e.id as event_id,
    e.title as event_title,
    b.tickets_booked,
    b.total_price,
    b.status
from bookings b
inner join users u
    on b.attendee_id = u.id
inner join events e
    on b.event_id = e.id
order by b.id asc;

// Query 2: Events with No Booking History //
// Find events that have never received a booking //

select
    e.id as event_id,
    e.title,
    e.category
from events e
where not exists (
    select 1
    from bookings b
    where b.event_id = e.id
)
order by e.id asc;


// Query 3: Upcoming Tech Events //
// Find upcoming tech events with available seats and order them by event date and ID //

select
    id as event_id,
    title,
    available_seats,
    price
from events
where category = 'tech'
and available_seats >= 1
and event_date >= '2027-02-01 09:00:00+06'
order by  event_date asc, id asc;


// Query 4: Event Booking Summary //
// Find events with more than 2 confirmed bookings and summarize their booking information //

select
    e.id as event_id,
    e.title,
    count(b.id) as confirmed_bookings,
    sum(b.tickets_booked) as tickets_sold,
    sum(b.total_price) as revenue
from events e
inner join bookings b
    on  e.id = b.event_id
where b.status = 'confirmed'
group by e.id, e.title
having count(b.id) > 2
order by revenue desc, e.id asc;