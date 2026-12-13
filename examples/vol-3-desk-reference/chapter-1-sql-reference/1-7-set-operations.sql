-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.7 Set Operations. PostgreSQL: run after 1-0-sample-data.sql.

SELECT customer_id FROM customers EXCEPT SELECT customer_id FROM orders ORDER BY 1;
SELECT customer_id FROM customers INTERSECT SELECT customer_id FROM orders ORDER BY 1;
SELECT count(*) FROM (
  SELECT customer_id FROM orders UNION ALL SELECT customer_id FROM orders) x;
