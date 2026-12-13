-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.4 Normalization vs Denormalization
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE customers (customer_id INT PRIMARY KEY, name TEXT, address TEXT);   -- the address book
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT REFERENCES customers (customer_id), amount NUMERIC);
INSERT INTO customers VALUES (1, 'Maria', '12 Oak St');
INSERT INTO orders VALUES (100, 1, 25), (101, 1, 40);
CREATE TABLE order_report AS                   -- the denormalized copy: labels printed from the book
SELECT o.order_id, o.amount, c.name, c.address
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;
UPDATE customers SET address = '9 Pine Ave' WHERE customer_id = 1;   -- Maria moves: one change in the source
SELECT address FROM order_report;              -- the copy still shows the old address
DROP TABLE order_report;                       -- rebuild the copy from the source
CREATE TABLE order_report AS
SELECT o.order_id, o.amount, c.name, c.address
FROM orders o JOIN customers c ON c.customer_id = o.customer_id;
SELECT address FROM order_report;              -- now both rows show the new address
