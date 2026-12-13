-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.6 Partitioning
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE receipts (receipt_id INT, receipt_date DATE, amount NUMERIC)
PARTITION BY RANGE (receipt_date);                                                          -- the table is split by date
CREATE TABLE receipts_2026_11 PARTITION OF receipts FOR VALUES FROM ('2026-11-01') TO ('2026-12-01');   -- November's drawer
CREATE TABLE receipts_2026_12 PARTITION OF receipts FOR VALUES FROM ('2026-12-01') TO ('2027-01-01');   -- December's drawer
INSERT INTO receipts VALUES (1, '2026-11-15', 5), (2, '2026-12-04', 9);
EXPLAIN SELECT SUM(amount) FROM receipts WHERE receipt_date = '2026-12-04';                 -- the plan lists only December's drawer
