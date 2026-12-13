-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.1 Row vs Columnar Storage
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: the same table queried two ways
SELECT SUM(amount) FROM `my_project.sales_dataset.sales`;     -- reads one column
SELECT * FROM `my_project.sales_dataset.sales`;               -- reads all five columns
