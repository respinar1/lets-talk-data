-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.2 ETL vs ELT
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE raw_orders (order_id TEXT, amount TEXT, country TEXT);     -- the whole produce, as delivered
INSERT INTO raw_orders VALUES ('1', '12.50', ' us'), ('2', 'N/A', 'US'), ('3', '7', ' de ');
CREATE TABLE clean_orders AS                                           -- the first recipe
SELECT order_id::int AS order_id,
       CASE WHEN amount ~ '^[0-9.]+$' THEN amount::numeric END AS amount,   -- text that is not a number becomes NULL
       UPPER(TRIM(country)) AS country
FROM raw_orders;
SELECT * FROM clean_orders ORDER BY order_id;
DROP TABLE clean_orders;                                               -- a new rule: a missing amount counts as 0
CREATE TABLE clean_orders AS
SELECT order_id::int AS order_id,
       COALESCE(CASE WHEN amount ~ '^[0-9.]+$' THEN amount::numeric END, 0) AS amount,
       UPPER(TRIM(country)) AS country
FROM raw_orders;                                                       -- rebuilt from raw, with no new extraction
SELECT * FROM clean_orders ORDER BY order_id;
