-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.2 Aggregation and GROUP BY. PostgreSQL: run after 1-0-sample-data.sql.

SELECT status, count(*) AS n, sum(total) AS revenue
FROM orders GROUP BY status ORDER BY status;
SELECT customer_id, sum(total) FROM orders
GROUP BY customer_id HAVING sum(total) > 20 ORDER BY 1;
SELECT count(*) AS all_rows, count(city) AS non_null_city,
       count(DISTINCT city) AS cities FROM customers;
SELECT count(*) FILTER (WHERE status = 'paid') AS paid,
       count(*) FILTER (WHERE status <> 'paid') AS other FROM orders;
