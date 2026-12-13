-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.5 Watermarks
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE source_rows (id TEXT PRIMARY KEY, updated_at DATE, v INT);
CREATE TABLE target_rows (id TEXT PRIMARY KEY, updated_at DATE, v INT);
CREATE TABLE watermark   (job TEXT PRIMARY KEY, last_value DATE);        -- the bookmark, kept in a durable table
INSERT INTO watermark VALUES ('load_rows', '1900-01-01');
INSERT INTO source_rows VALUES ('a', '2026-12-01', 1), ('b', '2026-12-02', 2);
BEGIN;                                                                    -- run 1
INSERT INTO target_rows
SELECT * FROM source_rows
WHERE updated_at >= (SELECT last_value FROM watermark WHERE job = 'load_rows')   -- start at the bookmark, inclusive
ON CONFLICT (id) DO UPDATE SET updated_at = EXCLUDED.updated_at, v = EXCLUDED.v;
UPDATE watermark SET last_value = (SELECT MAX(updated_at) FROM target_rows)      -- move the bookmark after the rows are saved
WHERE job = 'load_rows';
COMMIT;
INSERT INTO source_rows VALUES ('c', '2026-12-02', 3);                    -- a row arrives that shares the boundary date
SELECT COUNT(*) AS picked_with_gt FROM source_rows WHERE updated_at >  (SELECT last_value FROM watermark);   -- 0: misses c
SELECT COUNT(*) AS picked_with_ge FROM source_rows WHERE updated_at >= (SELECT last_value FROM watermark);   -- 2: picks b and c
