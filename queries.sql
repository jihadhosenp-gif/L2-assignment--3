//Query 1: Booking Histo//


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

