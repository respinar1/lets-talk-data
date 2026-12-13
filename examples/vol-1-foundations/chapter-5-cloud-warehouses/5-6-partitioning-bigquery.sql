-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.6 Partitioning
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: the same idea
CREATE TABLE my_project.sales_dataset.receipts (
    receipt_id   INT64,
    receipt_date DATE,
    amount       NUMERIC
)
PARTITION BY receipt_date
OPTIONS (require_partition_filter = TRUE);                      -- queries must name a date range
SELECT SUM(amount) FROM `my_project.sales_dataset.receipts`
WHERE receipt_date = '2026-12-04';                              -- reads one partition
