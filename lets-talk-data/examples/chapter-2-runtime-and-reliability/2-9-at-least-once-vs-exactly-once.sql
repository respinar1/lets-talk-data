-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.9 At-Least-Once vs Exactly-Once
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE received_parcels (
    tracking_no  TEXT PRIMARY KEY,   -- the sender's ID for the parcel, the same on every redelivery
    item         TEXT
);
CREATE TABLE inventory (
    item      TEXT PRIMARY KEY,
    quantity  INTEGER NOT NULL
);
INSERT INTO inventory VALUES ('books', 10);
WITH new_parcel AS (
    INSERT INTO received_parcels (tracking_no, item)
    VALUES ('TRK-9001', 'books')
    ON CONFLICT (tracking_no) DO NOTHING          -- a repeat of this tracking number is ignored
    RETURNING item                                -- returns a row only if the parcel was new
)
UPDATE inventory
SET quantity = quantity + 1                       -- add to stock
WHERE item IN (SELECT item FROM new_parcel);      -- only when the parcel was new
