-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.7 Clustering
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery
CREATE TABLE my_project.sales_dataset.receipts_clustered (
    receipt_id   INT64,
    receipt_date DATE,
    store_id     STRING,
    amount       NUMERIC
)
PARTITION BY receipt_date                                       -- the drawer
CLUSTER BY store_id;                                            -- the section inside the drawer
SELECT SUM(amount)
FROM `my_project.sales_dataset.receipts_clustered`
WHERE receipt_date = '2026-12-04'                               -- opens one drawer
  AND store_id = 'S7';                                          -- skips to one section
