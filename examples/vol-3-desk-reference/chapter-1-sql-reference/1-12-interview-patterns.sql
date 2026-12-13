-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.12 Interview Patterns. PostgreSQL: run after 1-0-sample-data.sql.

-- keep the latest copy of each event
SELECT DISTINCT ON (event_id) event_id, user_id, kind
FROM events ORDER BY event_id, event_ts DESC;
-- consecutive login days per user (gaps and islands)
WITH d AS (SELECT DISTINCT user_id, event_ts::date AS day FROM events WHERE kind = 'login'),
g AS (SELECT user_id, day,
  day - (row_number() OVER (PARTITION BY user_id ORDER BY day))::int AS grp FROM d)
SELECT user_id, min(day) AS start_day, max(day) AS end_day, count(*) AS days
FROM g GROUP BY user_id, grp ORDER BY user_id, start_day;
-- share of revenue by status
SELECT status, sum(total) AS revenue,
  round(100 * sum(total) / sum(sum(total)) OVER (), 1) AS pct
FROM orders GROUP BY status ORDER BY status;
-- days with no orders in the first week of May
SELECT d::date AS missing_day
FROM generate_series(DATE '2026-05-01', DATE '2026-05-07', interval '1 day') d
LEFT JOIN (SELECT DISTINCT order_date FROM orders) o ON o.order_date = d::date
WHERE o.order_date IS NULL ORDER BY 1;
