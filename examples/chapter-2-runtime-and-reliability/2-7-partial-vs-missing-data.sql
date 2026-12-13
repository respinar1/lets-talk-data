-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.7 Partial vs Missing Data
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE stores         (store_id TEXT PRIMARY KEY);                      -- the list of expected stores
CREATE TABLE store_baseline (store_id TEXT PRIMARY KEY, typical_lines INT);   -- each store's usual size
CREATE TABLE daily_sales    (store_id TEXT, sale_date DATE, line_no INT);     -- the sheets that arrived
INSERT INTO stores VALUES ('A'), ('B'), ('C');
INSERT INTO store_baseline VALUES ('A', 410), ('B', 380), ('C', 380);
INSERT INTO daily_sales SELECT 'A', DATE '2026-12-04', i FROM generate_series(1, 400) i;   -- complete
INSERT INTO daily_sales SELECT 'C', DATE '2026-12-04', i FROM generate_series(1, 90) i;    -- cut off

SELECT s.store_id                                   -- stores that should have sent a sheet
FROM stores s                                       -- the list of expected stores
LEFT JOIN daily_sales d
       ON d.store_id = s.store_id
      AND d.sale_date = '2026-12-04'                -- look for a sheet from that day
WHERE d.store_id IS NULL;                           -- no match means no sheet arrived

SELECT d.store_id,
       COUNT(*)         AS lines_today,             -- lines that arrived
       b.typical_lines                              -- lines this store usually sends
FROM daily_sales d
JOIN store_baseline b ON b.store_id = d.store_id    -- each store's usual size
WHERE d.sale_date = '2026-12-04'
GROUP BY d.store_id, b.typical_lines
HAVING COUNT(*) < 0.5 * b.typical_lines;            -- flag any sheet under half its usual size
