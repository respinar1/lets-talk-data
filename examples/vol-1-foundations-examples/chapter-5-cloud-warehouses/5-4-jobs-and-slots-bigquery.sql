-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.4 Jobs and Slots
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery
SELECT user_email,
       job_id,
       total_bytes_processed,                                       -- how much data the job read
       total_slot_ms                                                -- how much cook time it used
FROM `region-us`.INFORMATION_SCHEMA.JOBS_BY_PROJECT                 -- the order log for this region
WHERE creation_time > TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 DAY)
ORDER BY total_bytes_processed DESC
LIMIT 10;
