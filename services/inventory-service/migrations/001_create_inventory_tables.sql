
-- =========================================
-- 1. TRIPS TABLE
-- =========================================

CREATE TABLE trips (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,

    departure_time TIMESTAMPTZ NOT NULL,
    arrival_time TIMESTAMPTZ NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_trip_route
        CHECK (origin <> destination),

    CONSTRAINT valid_trip_time
        CHECK (arrival_time > departure_time)
);


-- =========================================
-- 2. SEATS TABLE
-- =========================================

CREATE TABLE seats (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    trip_id UUID NOT NULL
        REFERENCES trips(id) ON DELETE CASCADE,

    seat_number VARCHAR(10) NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_seat_status
        CHECK (status IN ('AVAILABLE', 'HELD', 'BOOKED')),

    CONSTRAINT unique_seat_per_trip
        UNIQUE (trip_id, seat_number),

    CONSTRAINT unique_seat_id_trip
        UNIQUE (id, trip_id)
);


-- =========================================
-- 3. SEAT HOLDS TABLE
-- =========================================

CREATE TABLE seat_holds (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    seat_id UUID NOT NULL
        REFERENCES seats(id) ON DELETE CASCADE,

    booking_id UUID NOT NULL,

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',

    expires_at TIMESTAMPTZ NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT valid_hold_status
        CHECK (status IN ('ACTIVE', 'RELEASED', 'CONFIRMED'))

);
CREATE UNIQUE INDEX idx_one_active_hold_per_seat
    ON seat_holds(seat_id)
    WHERE status = 'ACTIVE';
-- =========================================
-- INDEXES
-- =========================================

CREATE INDEX idx_trips_departure
    ON trips(departure_time);

CREATE INDEX idx_seats_trip_status
    ON seats(trip_id, status);

CREATE INDEX idx_holds_expiration
    ON seat_holds(expires_at)
    WHERE status = 'ACTIVE';
