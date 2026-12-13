-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 6.1 Data Quality Dimensions
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE delivery (item_id INT, item TEXT, qty INT, delivered_on DATE);
INSERT INTO delivery VALUES
 (1, 'eggs', 12, '2026-12-05'),
 (2, 'bread', 1, '2026-12-05'),
 (2, 'bread', 1, '2026-12-05'),      -- a duplicate
 (3, NULL, 2, '2026-12-05'),         -- a missing name
 (4, 'milk', -3, '2026-12-05');      -- an invalid quantity
SELECT
  COUNT(*) FILTER (WHERE item IS NULL)                        AS missing_item,      -- completeness
  COUNT(*) - COUNT(DISTINCT item_id)                          AS duplicate_rows,    -- uniqueness
  COUNT(*) FILTER (WHERE qty <= 0)                            AS invalid_qty,       -- validity
  MAX(delivered_on)                                           AS latest_delivery    -- timeliness
FROM delivery;
