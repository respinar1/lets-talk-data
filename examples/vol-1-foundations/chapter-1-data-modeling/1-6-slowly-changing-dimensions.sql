-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.6 Slowly Changing Dimensions
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE dim_customer (
    customer_key  INT PRIMARY KEY,         -- one per version: the card number
    customer_id   TEXT,                    -- the business key: the student's name or number
    city          TEXT,                    -- the tracked attribute
    valid_from    DATE,
    valid_to      DATE,                    -- 9999-12-31 means still current
    is_current    BOOLEAN
);
CREATE TABLE fact_sales (customer_id TEXT, sale_date DATE, amount NUMERIC);
INSERT INTO dim_customer VALUES (1, 'c1', 'Austin', '2026-01-01', '9999-12-31', TRUE);
INSERT INTO fact_sales VALUES ('c1', '2026-03-10', 100), ('c1', '2026-09-15', 200);
BEGIN;                                                    -- c1 moves to Denver on 1 July
UPDATE dim_customer SET valid_to = '2026-06-30', is_current = FALSE
WHERE customer_id = 'c1' AND is_current;                  -- staple an end date on the old card
INSERT INTO dim_customer VALUES (2, 'c1', 'Denver', '2026-07-01', '9999-12-31', TRUE);   -- add the new card
COMMIT;
SELECT d.city, SUM(f.amount) AS revenue
FROM fact_sales f
JOIN dim_customer d
  ON d.customer_id = f.customer_id
 AND f.sale_date BETWEEN d.valid_from AND d.valid_to      -- pick the card valid on the sale date
GROUP BY d.city ORDER BY 1;
