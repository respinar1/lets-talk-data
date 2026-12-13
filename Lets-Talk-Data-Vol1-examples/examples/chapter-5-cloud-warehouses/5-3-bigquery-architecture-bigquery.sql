-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.3 BigQuery Architecture
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery
CREATE SCHEMA IF NOT EXISTS my_project.sales_dataset            -- a dataset is created with CREATE SCHEMA
OPTIONS (location = 'US');                                      -- the location is fixed when the dataset is created
CREATE TABLE my_project.sales_dataset.orders (order_id INT64, amount NUMERIC);
SELECT * FROM `my_project.sales_dataset.orders`;                -- project.dataset.table; backticks protect special characters
