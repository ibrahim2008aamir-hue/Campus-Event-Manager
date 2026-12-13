# Campus Event Manager - ERD

```mermaid
erDiagram
    SOCIETIES ||--o{ EVENTS : organizes
    VENUES ||--o{ EVENTS : hosts
    STUDENTS ||--o{ REGISTRATIONS : makes
    EVENTS ||--o{ REGISTRATIONS : receives
    STUDENTS ||--o{ MEMBERSHIPS : holds
    SOCIETIES ||--o{ MEMBERSHIPS : has
    MEMBERSHIPS ||--o| EXECUTIVE_MEMBERS : specializes
    MEMBERSHIPS ||--o| GENERAL_MEMBERS : specializes

    SOCIETIES {
        INTEGER society_id PK
        TEXT society_name
        TEXT society_head
    }

    STUDENTS {
        INTEGER student_id PK
        TEXT student_name
        INTEGER semester
    }

    VENUES {
        INTEGER venue_id PK
        TEXT venue_name
        INTEGER venue_capacity
    }

    EVENTS {
        INTEGER event_id PK
        TEXT event_name
        TEXT event_date
        INTEGER society_id FK
        INTEGER venue_id FK
    }

    MEMBERSHIPS {
        INTEGER membership_id PK
        INTEGER student_id FK
        INTEGER society_id FK
        TEXT membership_type
        TEXT join_date
    }

    EXECUTIVE_MEMBERS {
        INTEGER membership_id PK,FK
        TEXT position
    }

    GENERAL_MEMBERS {
        INTEGER membership_id PK,FK
    }

    REGISTRATIONS {
        INTEGER registration_id PK
        INTEGER student_id FK
        INTEGER event_id FK
        TEXT registration_status
    }
