-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.1 Analytical vs Engineering SQL
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE orders (order_id INT PRIMARY KEY, order_date DATE, amount NUMERIC);
INSERT INTO orders VALUES (1, '2026-12-01', 10), (2, '2026-12-01', 20), (3, '2026-12-02', 5);
-- The home-cook version: the answer depends on the day it runs, and every column is pulled
SELECT * FROM orders WHERE order_date >= CURRENT_DATE - 1;
-- The restaurant version: the run date is a parameter and the columns are named
WITH params AS (SELECT DATE '2026-12-01' AS run_date)       -- the scheduler supplies this value
SELECT o.order_date, SUM(o.amount) AS revenue
FROM orders o
JOIN params p ON o.order_date = p.run_date
GROUP BY o.order_date;
