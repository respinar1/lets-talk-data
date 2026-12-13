-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.8 Data Quality Tests
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE customers (customer_id INT, email TEXT);
CREATE TABLE orders (order_id INT, customer_id INT, status TEXT, amount NUMERIC);
INSERT INTO customers VALUES (1, 'a@x.com'), (2, 'b@x.com'), (2, 'b@x.com'), (3, NULL);     -- a duplicate and an empty email
INSERT INTO orders VALUES (10, 1, 'paid', 20), (11, 9, 'paid', 15), (12, 1, 'refunded', -5), (13, 2, 'lost', 30);

SELECT customer_id, COUNT(*) FROM customers GROUP BY customer_id HAVING COUNT(*) > 1;       -- unique key: fails, returns customer 2
SELECT * FROM customers WHERE email IS NULL;                                                -- not null: fails, returns customer 3
SELECT o.* FROM orders o LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;                                                                -- referential integrity: fails, returns order 11
SELECT * FROM orders WHERE status NOT IN ('paid', 'refunded');                              -- accepted values: fails, returns order 13
SELECT * FROM orders WHERE amount < 0 AND status = 'paid';                                  -- range: passes, returns no rows
