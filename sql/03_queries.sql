PRAGMA foreign_keys = ON;

-- QUERY 1: Display events with society names

SELECT
    e.event_id,
    e.event_name,
    e.event_date,
    s.society_name
FROM events e
JOIN societies s
ON e.society_id = s.society_id
ORDER BY e.event_id;

-- QUERY 2: Display students registered for events

SELECT
    st.student_name,
    e.event_name,
    r.registration_status
FROM registrations r
JOIN students st
ON r.student_id = st.student_id
JOIN events e
ON r.event_id = e.event_id
ORDER BY st.student_name;

-- QUERY 3: Students registered for more than two events

SELECT
    st.student_id,
    st.student_name,
    COUNT(r.event_id) AS total_events
FROM students st
JOIN registrations r
ON st.student_id = r.student_id
GROUP BY st.student_id, st.student_name
HAVING COUNT(r.event_id) > 2
ORDER BY total_events DESC;

-- QUERY 4: Societies organizing more than one event

SELECT
    s.society_name,
    COUNT(e.event_id) AS total_events
FROM societies s
JOIN events e
ON s.society_id = e.society_id
GROUP BY s.society_id, s.society_name
HAVING COUNT(e.event_id) > 1
ORDER BY total_events DESC;

-- QUERY 5: Event with the highest registrations

SELECT
    e.event_name,
    COUNT(r.registration_id) AS total_registrations
FROM events e
LEFT JOIN registrations r
ON e.event_id = r.event_id
GROUP BY e.event_id, e.event_name
ORDER BY total_registrations DESC, e.event_id
LIMIT 1;

-- QUERY 6: UPDATE with safe WHERE

BEGIN TRANSACTION;

UPDATE registrations
SET registration_status = 'Attended'
WHERE registration_id = 1;

SELECT
    registration_id,
    registration_status
FROM registrations
WHERE registration_id = 1;

ROLLBACK;

-- QUERY 7: DELETE with safe WHERE

BEGIN TRANSACTION;

DELETE FROM registrations
WHERE registration_id = 30;

SELECT changes() AS deleted_rows;

SELECT COUNT(*) AS remaining_registrations
FROM registrations;

ROLLBACK;
