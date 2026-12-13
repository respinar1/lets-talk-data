-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.3 Joins. PostgreSQL: run after 1-0-sample-data.sql.

-- left join and test for null
SELECT c.name FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;
-- not exists
SELECT c.name FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);
-- avoid NOT IN when the subquery can return NULL
SELECT c.name, count(o.order_id) AS orders
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.name ORDER BY c.name;
SELECT sum(o.total) AS wrong_total
FROM orders o JOIN order_lines l ON l.order_id = o.order_id;
SELECT sum(total) AS right_total FROM orders;
SELECT p.category, sum(l.quantity * l.unit_price) AS sales
FROM order_lines l JOIN products p USING (product_id)
GROUP BY p.category ORDER BY p.category;
