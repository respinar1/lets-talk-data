-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 7.3 Offsets and Delivery Guarantees
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE totals (order_id INT PRIMARY KEY, amount INT);       -- the idempotent sink
INSERT INTO totals VALUES (1, 50) ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount;
INSERT INTO totals VALUES (2, 70) ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount;
-- crash here, before the offset is committed: the broker will redeliver orders 1 and 2
INSERT INTO totals VALUES (1, 50) ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount;
INSERT INTO totals VALUES (2, 70) ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount;
SELECT COUNT(*) AS rows, SUM(amount) AS total FROM totals;
