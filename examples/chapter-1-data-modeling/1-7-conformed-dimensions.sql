-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.7 Conformed Dimensions
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE dim_product (product_key INT PRIMARY KEY, name TEXT);          -- the shared catalogue
CREATE TABLE fact_sales   (product_key INT REFERENCES dim_product, units INT);
CREATE TABLE fact_returns (product_key INT REFERENCES dim_product, units INT);
INSERT INTO dim_product VALUES (1, 'Notebook'), (2, 'Mug');
INSERT INTO fact_sales   VALUES (1, 10), (1, 10), (2, 5);
INSERT INTO fact_returns VALUES (1, 2), (2, 1), (2, 1);
WITH s AS (SELECT product_key, SUM(units) AS sold     FROM fact_sales   GROUP BY product_key),   -- total each fact first
     r AS (SELECT product_key, SUM(units) AS returned FROM fact_returns GROUP BY product_key)
SELECT p.name, s.sold, r.returned, ROUND(r.returned::numeric / s.sold, 2) AS return_rate
FROM dim_product p
JOIN s ON s.product_key = p.product_key       -- then combine through the shared dimension
JOIN r ON r.product_key = p.product_key
ORDER BY p.name;
