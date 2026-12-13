PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

INSERT INTO venues
(venue_id, venue_name, venue_capacity)
VALUES
(9, 'Innovation Hall', 120),
(10, 'Conference Room A', 60),
(11, 'Conference Room B', 60),
(12, 'Sports Complex', 400),
(13, 'Library Seminar Room', 45),
(14, 'Engineering Auditorium', 250),
(15, 'Student Activity Center', 180);

COMMIT;
