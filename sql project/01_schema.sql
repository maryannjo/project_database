-- Turf Booking Database (SQLite)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS turfs;

CREATE TABLE turfs (
    turf_id     INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    hourly_rate INTEGER NOT NULL
);

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    phone       TEXT
);

CREATE TABLE bookings (
    booking_id  INTEGER PRIMARY KEY,
    turf_id     INTEGER NOT NULL REFERENCES turfs(turf_id),
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    start_time  TEXT NOT NULL,   -- 'YYYY-MM-DD HH:MM'
    end_time    TEXT NOT NULL,
    amount      INTEGER NOT NULL,
    status      TEXT NOT NULL CHECK (status IN ('confirmed','cancelled')),
    CHECK (end_time > start_time)
);
