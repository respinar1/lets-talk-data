-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.5 Window Functions. PostgreSQL: run after 1-0-sample-data.sql.

SELECT order_date, order_id,
  row_number() OVER (ORDER BY order_date, order_id) AS rn,
  rank()       OVER (ORDER BY order_date) AS rk,
  dense_rank() OVER (ORDER BY order_date) AS drk
FROM orders ORDER BY order_date, order_id;
SELECT order_date, total, sum(total) OVER (ORDER BY order_date, order_id) AS running
FROM orders ORDER BY order_date, order_id;
SELECT customer_id, order_date, total,
  total - lag(total) OVER (PARTITION BY customer_id ORDER BY order_date) AS change
FROM orders ORDER BY customer_id, order_date;
