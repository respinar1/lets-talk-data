-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.4 Full Refresh vs Incremental
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE source_orders (order_id INT PRIMARY KEY, updated_at DATE, amount NUMERIC);
CREATE TABLE target_orders (order_id INT PRIMARY KEY, updated_at DATE, amount NUMERIC);
INSERT INTO source_orders VALUES (1, '2026-12-01', 10), (2, '2026-12-01', 20), (3, '2026-12-02', 30);
INSERT INTO target_orders                                     -- run 1: the target is empty, so everything is new
SELECT * FROM source_orders
WHERE updated_at > (SELECT COALESCE(MAX(updated_at), DATE '1900-01-01') FROM target_orders)
ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount, updated_at = EXCLUDED.updated_at;
UPDATE source_orders SET amount = 25, updated_at = '2026-12-03' WHERE order_id = 2;   -- an old order changes
INSERT INTO source_orders VALUES (4, '2026-12-03', 40);                               -- a new order arrives
INSERT INTO target_orders                                     -- run 2: only rows newer than the target's latest
SELECT * FROM source_orders
WHERE updated_at > (SELECT COALESCE(MAX(updated_at), DATE '1900-01-01') FROM target_orders)
ON CONFLICT (order_id) DO UPDATE SET amount = EXCLUDED.amount, updated_at = EXCLUDED.updated_at;
SELECT * FROM target_orders ORDER BY order_id;
