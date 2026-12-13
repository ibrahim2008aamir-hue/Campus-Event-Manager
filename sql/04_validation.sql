PRAGMA foreign_keys = ON;

-- TEST 1: Duplicate Primary Key
INSERT INTO students (student_id, student_name, semester)
VALUES (301, 'Duplicate Student', 3);

-- TEST 2: Invalid Foreign Key
INSERT INTO registrations
(registration_id, student_id, event_id, registration_status)
VALUES (999, 99999, 101, 'Confirmed');

-- TEST 3: Invalid Semester
INSERT INTO students (student_id, student_name, semester)
VALUES (999, 'Invalid Student', 12);
