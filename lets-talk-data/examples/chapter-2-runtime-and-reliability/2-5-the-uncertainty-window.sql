-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.5 The Uncertainty Window
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE pizza_orders (
    order_id  TEXT PRIMARY KEY,   -- the idempotency key: created once by the caller, reused on every retry
    item      TEXT                -- what was ordered
);
INSERT INTO pizza_orders (order_id, item)
VALUES ('4412', 'large pepperoni')    -- the order, carrying its number
ON CONFLICT (order_id) DO NOTHING;    -- if the shop already has order 4412, ignore the repeat
