PRAGMA foreign_keys = ON;

-- TABLE 1: SOCIETIES
CREATE TABLE IF NOT EXISTS societies (
    society_id INTEGER PRIMARY KEY,
    society_name TEXT NOT NULL UNIQUE,
    society_head TEXT NOT NULL
);

-- TABLE 2: STUDENTS
CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    semester INTEGER NOT NULL
        CHECK (semester BETWEEN 1 AND 8)
);

-- TABLE 3: VENUES
CREATE TABLE IF NOT EXISTS venues (
    venue_id INTEGER PRIMARY KEY,
    venue_name TEXT NOT NULL UNIQUE,
    venue_capacity INTEGER NOT NULL
        CHECK (venue_capacity > 0)
);

-- TABLE 4: EVENTS
CREATE TABLE IF NOT EXISTS events (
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

-- TABLE 5: MEMBERSHIPS
CREATE TABLE IF NOT EXISTS memberships (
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

-- TABLE 6: EXECUTIVE MEMBERS
CREATE TABLE IF NOT EXISTS executive_members (
    membership_id INTEGER PRIMARY KEY,
    position TEXT NOT NULL,

    FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id)
);

-- TABLE 7: GENERAL MEMBERS
CREATE TABLE IF NOT EXISTS general_members (
    membership_id INTEGER PRIMARY KEY,

    FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id)
);

-- TABLE 8: REGISTRATIONS
CREATE TABLE IF NOT EXISTS registrations (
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

-- INDEXES
CREATE INDEX IF NOT EXISTS idx_events_society_id
ON events(society_id);

CREATE INDEX IF NOT EXISTS idx_registrations_event_id
ON registrations(event_id);

CREATE INDEX IF NOT EXISTS idx_registrations_student_id
ON registrations(student_id);
