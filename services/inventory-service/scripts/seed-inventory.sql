
-- Insert one sample trip and its seats.

WITH new_trip AS (
    INSERT INTO trips (
        origin,
        destination,
        departure_time,
        arrival_time
    )
    VALUES (
        'Addis Ababa',
        'Hawassa',
        '2027-01-15 09:00:00+03',
        '2027-01-15 13:00:00+03'
    )
    RETURNING id
)

INSERT INTO seats (trip_id, seat_number)
SELECT new_trip.id, seat_data.seat_number
FROM new_trip
CROSS JOIN (
    VALUES ('A1'), ('A2'), ('A3')
) AS seat_data(seat_number);
