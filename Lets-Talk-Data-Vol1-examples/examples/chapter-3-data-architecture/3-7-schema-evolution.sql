-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.7 Schema Evolution
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE raw_orders (order_id TEXT, amount TEXT, currency TEXT);        -- the sheet that arrived
CREATE TABLE expected_columns (column_name TEXT);                           -- the form we expected
INSERT INTO expected_columns VALUES ('order_id'), ('amount'), ('country');
SELECT COALESCE(e.column_name, a.column_name) AS column_name,
       CASE WHEN a.column_name IS NULL THEN 'missing' ELSE 'new' END AS status   -- a box that moved or appeared
FROM expected_columns e
FULL OUTER JOIN (
    SELECT column_name FROM information_schema.columns
    WHERE table_name = 'raw_orders'                                         -- the columns that really arrived
) a ON a.column_name = e.column_name
WHERE e.column_name IS NULL OR a.column_name IS NULL
ORDER BY 1;
