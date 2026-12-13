-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.6 File Formats: CSV, JSON and Parquet
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: loading Parquet files from Cloud Storage
LOAD DATA INTO mydataset.events
FROM FILES (format = 'PARQUET', uris = ['gs://my-bucket/events/*.parquet']);
