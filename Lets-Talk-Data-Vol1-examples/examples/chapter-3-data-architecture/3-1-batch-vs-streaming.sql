-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.1 Batch vs Streaming
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE parcels (
    parcel_id   INT PRIMARY KEY,
    posted_at   DATE,          -- event time: when the parcel was posted
    arrived_at  DATE           -- processing time: when the mailroom saw it
);
INSERT INTO parcels VALUES (1, '2026-12-01', '2026-12-01'),
                           (2, '2026-12-01', '2026-12-02'),   -- posted Monday, arrived Tuesday
                           (3, '2026-12-02', '2026-12-02');
SELECT arrived_at AS day, COUNT(*) AS parcels FROM parcels GROUP BY arrived_at ORDER BY 1;   -- by processing time
SELECT posted_at  AS day, COUNT(*) AS parcels FROM parcels GROUP BY posted_at  ORDER BY 1;   -- by event time
