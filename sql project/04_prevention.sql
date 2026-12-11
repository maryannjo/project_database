-- The fix: make the database refuse overlapping confirmed bookings.
CREATE TRIGGER IF NOT EXISTS prevent_double_booking
BEFORE INSERT ON bookings
WHEN NEW.status = 'confirmed'
BEGIN
    SELECT RAISE(ABORT, 'Double booking: slot overlaps an existing confirmed booking')
    WHERE EXISTS (
        SELECT 1 FROM bookings b
        WHERE b.turf_id = NEW.turf_id
          AND b.status = 'confirmed'
          AND b.start_time < NEW.end_time
          AND NEW.start_time < b.end_time
    );
END;

-- Test (run this AFTER the trigger exists; it should fail):
-- INSERT INTO bookings (turf_id,customer_id,start_time,end_time,amount,status)
-- VALUES (1,3,'2026-12-05 18:30','2026-12-05 19:30',1200,'confirmed');
