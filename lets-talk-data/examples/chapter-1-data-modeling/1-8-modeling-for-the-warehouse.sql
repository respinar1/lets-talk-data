-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.8 Modeling for the Warehouse
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE orders_nested (
    order_id  INT PRIMARY KEY,
    items     JSONB                       -- the items listed on the order slip
);
INSERT INTO orders_nested VALUES
    (1, '[{"sku": "A", "qty": 2}, {"sku": "B", "qty": 1}]'),
    (2, '[{"sku": "A", "qty": 5}]');
SELECT o.order_id, i->>'sku' AS sku, (i->>'qty')::int AS qty   -- expand the slip into one row per item
FROM orders_nested o, jsonb_array_elements(o.items) AS i
ORDER BY o.order_id, sku;
