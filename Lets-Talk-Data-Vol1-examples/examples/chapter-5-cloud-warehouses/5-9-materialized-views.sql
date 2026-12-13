-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.9 Materialized Views
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE receipts (receipt_date DATE, amount NUMERIC);
INSERT INTO receipts VALUES ('2026-12-01', 10), ('2026-12-01', 20), ('2026-12-02', 5);
CREATE MATERIALIZED VIEW daily_revenue AS                       -- the scoreboard
SELECT receipt_date, SUM(amount) AS revenue FROM receipts GROUP BY receipt_date;
INSERT INTO receipts VALUES ('2026-12-02', 15);                 -- a new point is scored
SELECT * FROM daily_revenue ORDER BY receipt_date;              -- the board still shows 5 for December 2
REFRESH MATERIALIZED VIEW daily_revenue;                        -- an official updates the board
SELECT * FROM daily_revenue ORDER BY receipt_date;              -- now it shows 20
