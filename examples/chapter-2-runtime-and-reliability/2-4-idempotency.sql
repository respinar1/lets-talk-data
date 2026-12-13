-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.4 Idempotency
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE guest_book (
    guest_id  TEXT PRIMARY KEY,   -- the guest number on the badge; no two rows may share one
    name      TEXT,               -- the name written on the line
    phone     TEXT                -- the phone number written on the line
);

INSERT INTO guest_book (guest_id, name, phone)   -- try to add a new line to the book
VALUES ('g1', 'Maria Garcia', '555-0100')        -- the sign-in details being written
ON CONFLICT (guest_id)                           -- triggers if this guest number is already in the book
DO UPDATE SET                                    -- if so, correct the existing line
    name  = EXCLUDED.name,                       -- EXCLUDED = the row you tried to insert, so this is the new name
    phone = EXCLUDED.phone;                      -- and the new phone number
