-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.8 Modeling for the Warehouse
-- BigQuery. Replace my_project and the dataset names with your own.

-- BigQuery: the same idea with an ARRAY of STRUCTs
SELECT o.order_id, i.sku, i.qty
FROM orders_nested AS o, UNNEST(o.items) AS i;
