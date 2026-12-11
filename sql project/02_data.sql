INSERT INTO turfs VALUES
 (1,'Turf A - Tambaram',1200),
 (2,'Turf B - Velachery',1000);

INSERT INTO customers VALUES
 (1,'Arun','9000000001'),(2,'Divya','9000000002'),(3,'Karthik','9000000003'),
 (4,'Meena','9000000004'),(5,'Suresh','9000000005'),(6,'Priya','9000000006'),
 (7,'Vignesh','9000000007'),(8,'Lakshmi','9000000008');

INSERT INTO bookings (turf_id,customer_id,start_time,end_time,amount,status) VALUES
 -- Saturday 2026-12-05, Turf A
 (1,1,'2026-12-05 18:00','2026-12-05 20:00',2400,'confirmed'),
 (1,2,'2026-12-05 19:00','2026-12-05 21:00',2400,'confirmed'),  -- DOUBLE BOOKING with Arun
 (1,3,'2026-12-05 21:00','2026-12-05 22:00',1200,'confirmed'),
 (1,4,'2026-12-05 20:30','2026-12-05 21:30',1200,'cancelled'),  -- cancelled: NOT a conflict
 -- Sunday 2026-12-06, Turf A
 (1,5,'2026-12-06 06:00','2026-12-06 08:00',2400,'confirmed'),
 (1,6,'2026-12-06 10:00','2026-12-06 11:00',1200,'confirmed'),
 (1,7,'2026-12-06 18:00','2026-12-06 20:00',2400,'confirmed'),
 (1,8,'2026-12-06 19:30','2026-12-06 21:00',1800,'confirmed'),  -- DOUBLE BOOKING with Vignesh
 -- Saturday 2026-12-05, Turf B
 (2,2,'2026-12-05 17:00','2026-12-05 19:00',2000,'confirmed'),
 (2,4,'2026-12-05 19:00','2026-12-05 20:00',1000,'confirmed'),  -- back-to-back: fine
 (2,6,'2026-12-05 22:00','2026-12-05 23:00',1000,'confirmed'),
 -- Sunday 2026-12-06, Turf B
 (2,1,'2026-12-06 07:00','2026-12-06 09:00',2000,'confirmed'),
 (2,3,'2026-12-06 08:30','2026-12-06 09:30',1000,'confirmed'),  -- DOUBLE BOOKING with Arun
 (2,5,'2026-12-06 18:00','2026-12-06 20:00',2000,'confirmed'),
 (2,7,'2026-12-06 20:00','2026-12-06 22:00',2000,'confirmed');
