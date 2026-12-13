-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.2 Grain
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE orders (
    order_id     INT PRIMARY KEY,      -- one row per receipt
    order_total  NUMERIC               -- the receipt's total
);
CREATE TABLE order_lines (
    order_id  INT REFERENCES orders (order_id),   -- which receipt the line is on
    line_no   INT,                     -- one row per item line
    amount    NUMERIC,                 -- the line's amount
    PRIMARY KEY (order_id, line_no)
);
INSERT INTO orders VALUES (1, 30), (2, 50);
INSERT INTO order_lines VALUES (1, 1, 10), (1, 2, 20), (2, 1, 50);
SELECT SUM(o.order_total) AS wrong_total      -- receipt total repeated on every line
FROM orders o
JOIN order_lines l ON l.order_id = o.order_id;
SELECT SUM(amount) AS right_total             -- sum at the line grain
FROM order_lines;
