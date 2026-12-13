-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.7 Late-Arriving Data
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE dim_sender   (sender_key TEXT PRIMARY KEY, sender_name TEXT);
CREATE TABLE fact_parcels (parcel_id INT PRIMARY KEY, sender_key TEXT, weight_kg NUMERIC);
INSERT INTO dim_sender   VALUES ('S1', 'Acme');
INSERT INTO fact_parcels VALUES (1, 'S1', 2), (2, 'S9', 3);        -- parcel 2 names a sender we have no record of yet
SELECT COUNT(*) AS rows_with_inner_join                            -- 1: parcel 2 vanishes
FROM fact_parcels f JOIN dim_sender d ON d.sender_key = f.sender_key;
INSERT INTO dim_sender                                             -- an inferred member: a blank card for S9
SELECT DISTINCT f.sender_key, 'Unknown' FROM fact_parcels f
WHERE f.sender_key NOT IN (SELECT sender_key FROM dim_sender);
SELECT COUNT(*) AS rows_after_placeholder                          -- 2: both parcels appear
FROM fact_parcels f JOIN dim_sender d ON d.sender_key = f.sender_key;

UPDATE dim_sender SET sender_name = 'Bolt Ltd' WHERE sender_key = 'S9';   -- the real details arrive late
SELECT f.parcel_id, d.sender_name
FROM fact_parcels f JOIN dim_sender d ON d.sender_key = f.sender_key ORDER BY 1;
