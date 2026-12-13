-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.5 IAM and Least Privilege
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: read access to one dataset only, granted with SQL
GRANT `roles/bigquery.dataViewer`
ON SCHEMA `my_project.sales_dataset`
TO "user:ana@example.com";
