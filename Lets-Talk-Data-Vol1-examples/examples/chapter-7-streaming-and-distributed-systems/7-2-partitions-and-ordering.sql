-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 7.2 Partitions and Ordering
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE events (seq INT, customer_id INT, action TEXT);
INSERT INTO events VALUES
 (1, 101, 'buy'), (2, 102, 'buy'), (3, 101, 'refund'), (4, 103, 'buy'), (5, 102, 'refund');
SELECT customer_id % 3 AS lane, seq, customer_id, action     -- lane chosen by the key
FROM events
ORDER BY lane, seq;                                           -- order is kept inside each lane
