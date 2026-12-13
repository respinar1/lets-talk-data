-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.13 PostgreSQL and BigQuery Differences. PostgreSQL: run after 1-0-sample-data.sql.

-- PostgreSQL
SELECT * FROM (
  SELECT *, row_number() OVER (PARTITION BY event_id ORDER BY event_ts DESC) AS rn
  FROM events
) t WHERE rn = 1;
