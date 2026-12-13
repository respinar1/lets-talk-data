-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.3 Data Lake, Warehouse and Lakehouse
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: lake files read in place through an external table
CREATE EXTERNAL TABLE mydataset.events_ext
OPTIONS (format = 'PARQUET', uris = ['gs://my-bucket/events/*.parquet']);
