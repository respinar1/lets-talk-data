-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 6.3 Observability
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE daily_loads (load_date DATE, row_count INT);
INSERT INTO daily_loads VALUES
 ('2026-11-29', 1000), ('2026-11-30', 1020), ('2026-12-01', 990),
 ('2026-12-02', 1010), ('2026-12-03', 1005), ('2026-12-04', 995),
 ('2026-12-05', 1015), ('2026-12-06', 400);
WITH baseline AS (
  SELECT AVG(row_count) AS avg_rows FROM daily_loads WHERE load_date < '2026-12-06'
)
SELECT d.load_date, d.row_count, ROUND(b.avg_rows) AS baseline,
       d.row_count < 0.5 * b.avg_rows AS alert         -- alert if under half the normal volume
FROM daily_loads d CROSS JOIN baseline b
WHERE d.load_date = '2026-12-06';
