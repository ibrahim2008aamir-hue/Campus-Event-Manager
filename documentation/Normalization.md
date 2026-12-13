# Database Normalization (1NF, 2NF, 3NF)

## Original Flat File

The original dataset contains:

- society_id
- society_name
- society_head
- event_id
- event_name
- event_date
- venue
- venue_capacity
- student_id
- student_name
- semester
- registration_status

**Assumption:** One student registers once per event.

**Composite Key:** (event_id, student_id)

## First Normal Form (1NF)

### Problem
The flat file contains repeated society, event, venue and student details.

### Fix
Ensure every field contains one atomic value and each row is uniquely identifiable.

The supplied CSV already satisfies these conditions under the stated composite-key assumption.

### Still Wrong
Student details depend only on student_id, while event details depend only on event_id. These are partial dependencies.

## Second Normal Form (2NF)

### Problem
Non-key attributes depend on only part of the composite key.

### Fix
Separate the data into:

**STUDENTS**
- student_id (PK)
- student_name
- semester

**EVENT_DETAILS**
- event_id (PK)
- event_name
- event_date
- society_id
- society_name
- society_head
- venue
- venue_capacity

**REGISTRATIONS**
- event_id (PK/FK)
- student_id (PK/FK)
- registration_status

### Still Wrong
Society details depend on society_id, while venue capacity depends on venue. These create transitive dependencies.

## Third Normal Form (3NF)

### Problem
Non-key attributes depend indirectly on the key through other non-key attributes.

### Fix
Create separate tables:

**SOCIETIES**
- society_id (PK)
- society_name
- society_head

**VENUES**
- venue_id (PK)
- venue_name
- venue_capacity

**EVENTS**
- event_id (PK)
- event_name
- event_date
- society_id (FK)
- venue_id (FK)

**STUDENTS**
- student_id (PK)
- student_name
- semester

**REGISTRATIONS**
- registration_id (PK)
- student_id (FK)
- event_id (FK)
- registration_status

### Result
The database reduces redundancy and improves data integrity.

## Additional EERD Tables

**MEMBERSHIPS**
- membership_id (PK)
- student_id (FK)
- society_id (FK)
- membership_type
- join_date

**EXECUTIVE_MEMBERS**
- membership_id (PK/FK)
- position

**GENERAL_MEMBERS**
- membership_id (PK/FK)

These tables support the society membership specialization.

## Conclusion

Normalization organizes data into related tables, reduces duplication, and prevents update, insertion and deletion anomalies.
