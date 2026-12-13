-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.4 Medallion Architecture
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE bronze_orders (order_id TEXT, amount TEXT);                -- the ore, exactly as received
INSERT INTO bronze_orders VALUES ('1', '10.0'), ('1', '10.0'),          -- a duplicate
                                 ('2', 'abc'),                          -- a bad value
                                 ('3', '5');
CREATE TABLE silver_orders AS                                           -- the refined metal
SELECT DISTINCT order_id::int AS order_id, amount::numeric AS amount
FROM bronze_orders
WHERE amount ~ '^[0-9.]+$';                                             -- drop rows that fail the check
CREATE TABLE gold_order_totals AS                                       -- the finished jewelry
SELECT COUNT(*) AS orders, SUM(amount) AS revenue FROM silver_orders;
SELECT * FROM gold_order_totals;
