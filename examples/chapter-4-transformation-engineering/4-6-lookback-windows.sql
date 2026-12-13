-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.6 Lookback Windows
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE source_events (event_id INT PRIMARY KEY, event_date DATE, amount NUMERIC);
CREATE TABLE target_events (event_id INT PRIMARY KEY, event_date DATE, amount NUMERIC);
INSERT INTO source_events VALUES (1, '2026-12-01', 10), (2, '2026-12-02', 20), (3, '2026-12-03', 30);
INSERT INTO target_events SELECT * FROM source_events;                      -- everything up to 12-03 is loaded
INSERT INTO source_events VALUES (4, '2026-12-02', 15),                     -- late: belongs to 12-02, arrives afterward
                                 (5, '2026-12-04', 25);                     -- new
SELECT COUNT(*) AS picked_by_watermark_only FROM source_events
WHERE event_date > (SELECT MAX(event_date) FROM target_events);             -- 1: only the new row, so the late row is missed
SELECT COUNT(*) AS picked_with_lookback FROM source_events
WHERE event_date >= (SELECT MAX(event_date) FROM target_events) - 3;        -- 5: rereads the last three days
INSERT INTO target_events
SELECT * FROM source_events
WHERE event_date >= (SELECT MAX(event_date) FROM target_events) - 3
ON CONFLICT (event_id) DO UPDATE SET event_date = EXCLUDED.event_date, amount = EXCLUDED.amount;
SELECT COUNT(*) AS target_rows FROM target_events;                          -- 5
