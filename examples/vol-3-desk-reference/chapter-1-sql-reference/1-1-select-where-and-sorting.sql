-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.1 SELECT, WHERE and Sorting. PostgreSQL: run after 1-0-sample-data.sql.

SELECT name, city FROM customers WHERE city = 'Leeds' ORDER BY name;
SELECT name FROM customers WHERE city <> 'Leeds' ORDER BY name;
SELECT name FROM customers WHERE city IS DISTINCT FROM 'Leeds' ORDER BY name;
SELECT order_id, total,
  CASE WHEN total >= 40 THEN 'large' WHEN total >= 10 THEN 'medium' ELSE 'small' END AS size
FROM orders ORDER BY order_id;
SELECT order_id FROM orders ORDER BY total DESC LIMIT 2 OFFSET 1;
