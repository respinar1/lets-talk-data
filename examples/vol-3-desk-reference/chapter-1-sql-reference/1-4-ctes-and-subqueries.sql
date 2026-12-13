-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.4 CTEs and Subqueries. PostgreSQL: run after 1-0-sample-data.sql.

WITH paid AS (SELECT * FROM orders WHERE status = 'paid'),
     per_customer AS (SELECT customer_id, sum(total) AS spent
                      FROM paid GROUP BY customer_id)
SELECT c.name, p.spent
FROM per_customer p JOIN customers c USING (customer_id)
ORDER BY p.spent DESC;
SELECT order_id FROM orders WHERE total > (SELECT avg(total) FROM orders) ORDER BY 1;
WITH RECURSIVE n(i) AS (SELECT 1 UNION ALL SELECT i + 1 FROM n WHERE i < 5)
SELECT sum(i) FROM n;
