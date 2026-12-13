-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.9 Materialized Views
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: refreshed automatically
CREATE MATERIALIZED VIEW my_project.sales_dataset.daily_revenue AS
SELECT receipt_date, SUM(amount) AS revenue
FROM my_project.sales_dataset.receipts
GROUP BY receipt_date;
