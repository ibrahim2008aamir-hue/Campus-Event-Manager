PRAGMA foreign_keys = ON;

CREATE TRIGGER IF NOT EXISTS validate_executive_member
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

CREATE TRIGGER IF NOT EXISTS validate_general_member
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
