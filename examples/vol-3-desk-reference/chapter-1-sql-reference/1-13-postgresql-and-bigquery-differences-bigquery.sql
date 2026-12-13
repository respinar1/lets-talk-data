-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.13 PostgreSQL and BigQuery Differences. BigQuery version.

-- BigQuery
SELECT * FROM events
QUALIFY row_number() OVER (PARTITION BY event_id ORDER BY event_ts DESC) = 1;
