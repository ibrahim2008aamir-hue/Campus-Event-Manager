# Campus Event Manager - EERD

## Membership Specialization

```mermaid
flowchart TD
    M["MEMBERSHIPS<br/>membership_id (PK)<br/>student_id (FK)<br/>society_id (FK)<br/>membership_type<br/>join_date"]

    S{"Specialization"}

    E["EXECUTIVE_MEMBERS<br/>membership_id (PK/FK)<br/>position"]

    G["GENERAL_MEMBERS<br/>membership_id (PK/FK)"]

    M --> S
    S -->|Executive| E
    S -->|General| G
```

### Specialization Rules

- **Superclass:** Memberships
- **Subclasses:** Executive Members and General Members
- **Disjoint:** A membership should belong to only one subtype.
- **Total:** Every membership should belong to a subtype.

Note: The current SQLite implementation only partially enforces these specialization rules.
