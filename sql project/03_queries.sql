.headers on
.mode column

-- Q1: Find every double booking (overlapping confirmed slots on the same turf)
-- Two slots overlap when each starts before the other ends.
SELECT t.name AS turf,
       a.booking_id AS booking_1, ca.name AS customer_1,
       b.booking_id AS booking_2, cb.name AS customer_2,
       MAX(a.start_time, b.start_time) AS overlap_start,
       MIN(a.end_time,   b.end_time)   AS overlap_end
FROM bookings a
JOIN bookings b   ON a.turf_id = b.turf_id
                 AND a.booking_id < b.booking_id
                 AND a.start_time < b.end_time
                 AND b.start_time < a.end_time
JOIN turfs t      ON t.turf_id = a.turf_id
JOIN customers ca ON ca.customer_id = a.customer_id
JOIN customers cb ON cb.customer_id = b.customer_id
WHERE a.status = 'confirmed' AND b.status = 'confirmed'
ORDER BY overlap_start;

-- Q2: Money at risk (hours double-sold x hourly rate), per turf
WITH conflicts AS (
    SELECT a.turf_id,
           (julianday(MIN(a.end_time, b.end_time)) -
            julianday(MAX(a.start_time, b.start_time))) * 24 AS overlap_hours
    FROM bookings a
    JOIN bookings b ON a.turf_id = b.turf_id
                   AND a.booking_id < b.booking_id
                   AND a.start_time < b.end_time
                   AND b.start_time < a.end_time
    WHERE a.status = 'confirmed' AND b.status = 'confirmed'
)
SELECT t.name AS turf,
       COUNT(*) AS conflicts,
       ROUND(SUM(c.overlap_hours), 1) AS hours_double_sold,
       ROUND(SUM(c.overlap_hours) * t.hourly_rate) AS refund_exposure_inr
FROM conflicts c JOIN turfs t ON t.turf_id = c.turf_id
GROUP BY t.turf_id;

-- Q3: Idle gaps between bookings (LAG window function) - sellable empty time
WITH ordered AS (
    SELECT turf_id, start_time, end_time,
           LAG(end_time) OVER (PARTITION BY turf_id, date(start_time)
                               ORDER BY start_time) AS prev_end
    FROM bookings
    WHERE status = 'confirmed'
)
SELECT t.name AS turf, o.prev_end AS free_from, o.start_time AS free_until,
       ROUND((julianday(o.start_time) - julianday(o.prev_end)) * 24, 1) AS free_hours
FROM ordered o JOIN turfs t ON t.turf_id = o.turf_id
WHERE o.prev_end IS NOT NULL AND o.start_time > o.prev_end
ORDER BY free_hours DESC;

-- Q4: Revenue by hour of day (when is demand highest?)
SELECT strftime('%H:00', start_time) AS start_hour,
       COUNT(*) AS bookings,
       SUM(amount) AS revenue
FROM bookings
WHERE status = 'confirmed'
GROUP BY start_hour
ORDER BY revenue DESC;
