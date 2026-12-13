-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.2 Modular CTE Design
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE raw_orders (order_id TEXT, order_date TEXT, amount TEXT);
INSERT INTO raw_orders VALUES ('1', '2026-12-01', '10.50'), ('2', '2026-12-01', 'n/a'), ('3', '2026-12-02', '5');
WITH source AS (                                  -- station 1: bring in the raw rows
    SELECT order_id, order_date, amount FROM raw_orders
),
cleaned AS (                                      -- station 2: fix the types and drop rows that fail
    SELECT order_id::int   AS order_id,
           order_date::date AS order_date,
           amount::numeric  AS amount
    FROM source
    WHERE amount ~ '^[0-9.]+$'
),
daily AS (                                        -- station 3: add up by day
    SELECT order_date, SUM(amount) AS revenue
    FROM cleaned
    GROUP BY order_date
)
SELECT * FROM daily ORDER BY order_date;          -- the finished product
