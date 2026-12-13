# Campus Event Manager - Physical Database Design

## Database Information

- Database Engine: SQLite
- Database File: Campus_Event_Manager.db
- Total Tables: 8

## Table Definitions

```sql
CREATE TABLE societies (
    society_id INTEGER PRIMARY KEY,
    society_name TEXT NOT NULL UNIQUE,
    society_head TEXT NOT NULL
);
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    semester INTEGER NOT NULL
        CHECK (semester BETWEEN 1 AND 8)
);
CREATE TABLE venues (
    venue_id INTEGER PRIMARY KEY,
    venue_name TEXT NOT NULL UNIQUE,
    venue_capacity INTEGER NOT NULL
        CHECK (venue_capacity > 0)
);
CREATE TABLE events (
    event_id INTEGER PRIMARY KEY,
    event_name TEXT NOT NULL,
    event_date TEXT NOT NULL
        CHECK (
            event_date GLOB
            '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'
        ),
    society_id INTEGER NOT NULL,
    venue_id INTEGER NOT NULL,

    FOREIGN KEY (society_id)
        REFERENCES societies(society_id),

    FOREIGN KEY (venue_id)
        REFERENCES venues(venue_id)
);
CREATE TABLE memberships (
    membership_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    society_id INTEGER NOT NULL,
    membership_type TEXT NOT NULL
        CHECK (membership_type IN ('Executive', 'General')),
    join_date TEXT NOT NULL,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (society_id)
        REFERENCES societies(society_id),

    UNIQUE (student_id, society_id)
);
CREATE TABLE executive_members (
    membership_id INTEGER PRIMARY KEY,
    position TEXT NOT NULL,

    FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id)
);
CREATE TABLE general_members (
    membership_id INTEGER PRIMARY KEY,

    FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id)
);
CREATE TABLE registrations (
    registration_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    registration_status TEXT NOT NULL
        DEFAULT 'Confirmed'
        CHECK (
            registration_status IN
            ('Confirmed', 'Waitlisted', 'Attended')
        ),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (event_id)
        REFERENCES events(event_id),

    UNIQUE (student_id, event_id)
);
CREATE INDEX idx_events_society_id
ON events(society_id);
CREATE INDEX idx_registrations_event_id
ON registrations(event_id);
CREATE INDEX idx_registrations_student_id
ON registrations(student_id);
CREATE TRIGGER validate_executive_member
BEFORE INSERT ON executive_members
BEGIN
    SELECT CASE
        WHEN NOT EXISTS (
            SELECT 1
            FROM memberships
            WHERE membership_id = NEW.membership_id
            AND membership_type = 'Executive'
        )
        THEN RAISE(ABORT, 'Membership must be Executive')
    END;

    SELECT CASE
        WHEN EXISTS (
            SELECT 1
            FROM general_members
            WHERE membership_id = NEW.membership_id
        )
        THEN RAISE(ABORT, 'Membership already belongs to General')
    END;
END;
CREATE TRIGGER validate_general_member
BEFORE INSERT ON general_members
BEGIN
    SELECT CASE
        WHEN NOT EXISTS (
            SELECT 1
            FROM memberships
            WHERE membership_id = NEW.membership_id
            AND membership_type = 'General'
        )
        THEN RAISE(ABORT, 'Membership must be General')
    END;

    SELECT CASE
        WHEN EXISTS (
            SELECT 1
            FROM executive_members
            WHERE membership_id = NEW.membership_id
        )
        THEN RAISE(ABORT, 'Membership already belongs to Executive')
    END;
END;
```

## Indexes

```text
idx_events_society_id     idx_registrations_event_id     idx_registrations_student_id
```

## Field Size Information

SQLite TEXT fields do not have an explicit maximum length unless enforced with a CHECK constraint.
INTEGER fields use SQLite integer storage.
Dates are stored as TEXT in YYYY-MM-DD format.

## Constraints

- PRIMARY KEY: Unique record identification
- FOREIGN KEY: Referential integrity
- NOT NULL: Required values
- UNIQUE: Prevent duplicate values
- CHECK: Restrict invalid values
- DEFAULT: Supply values when omitted
