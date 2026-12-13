-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.6 Dates, Strings and Types. PostgreSQL: run after 1-0-sample-data.sql.

SELECT date_trunc('week', DATE '2026-05-07')::date  AS week_start,
       date_trunc('month', DATE '2026-05-07')::date AS month_start;
SELECT DATE '2026-05-07' + 30 AS plus30,
       DATE '2026-05-07' - DATE '2026-05-01' AS days_between;
SELECT extract(dow FROM DATE '2026-05-07') AS dow,
       to_char(DATE '2026-05-07', 'Dy DD Mon') AS pretty;
SELECT 7/2 AS int_div, 7/2.0 AS dec_div;
SELECT d::date AS day
FROM generate_series(DATE '2026-05-01', DATE '2026-05-04', interval '1 day') d;
