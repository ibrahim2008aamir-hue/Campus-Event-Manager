PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

INSERT INTO memberships
(membership_id, student_id, society_id, membership_type, join_date)
VALUES
(1,301,101,'Executive','2026-09-01'),
(2,302,101,'General','2026-09-02'),
(3,303,102,'Executive','2026-09-03'),
(4,304,102,'General','2026-09-04'),
(5,305,103,'Executive','2026-09-05'),
(6,306,103,'General','2026-09-06'),
(7,307,104,'Executive','2026-09-07'),
(8,308,104,'General','2026-09-08'),
(9,309,105,'Executive','2026-09-09'),
(10,310,105,'General','2026-09-10'),
(11,311,106,'Executive','2026-09-11'),
(12,312,106,'General','2026-09-12'),
(13,313,107,'Executive','2026-09-13'),
(14,314,107,'General','2026-09-14'),
(15,315,108,'Executive','2026-09-15');

INSERT INTO executive_members (membership_id, position)
VALUES
(1,'President'),
(3,'Vice President'),
(5,'Sports Coordinator'),
(7,'Event Coordinator'),
(9,'Media Secretary'),
(11,'Music Coordinator'),
(13,'Photography Lead'),
(15,'General Secretary');

INSERT INTO general_members (membership_id)
VALUES
(2),(4),(6),(8),(10),(12),(14);

COMMIT;
