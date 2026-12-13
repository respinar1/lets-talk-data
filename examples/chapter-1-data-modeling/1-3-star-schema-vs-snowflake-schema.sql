-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.3 Star Schema vs Snowflake Schema
-- PostgreSQL. Run on an empty database, top to bottom.

-- Star: category sits directly on the product row
CREATE TABLE dim_product_star (product_key INT PRIMARY KEY, name TEXT, category_name TEXT);
-- Snowflake: category lives in its own table
CREATE TABLE dim_category (category_key INT PRIMARY KEY, category_name TEXT);
CREATE TABLE dim_product_sf (product_key INT PRIMARY KEY, name TEXT, category_key INT REFERENCES dim_category (category_key));
CREATE TABLE fact_sales (product_key INT, amount NUMERIC);
INSERT INTO dim_product_star VALUES (1, 'Notebook', 'Stationery'), (2, 'Mug', 'Kitchen');
INSERT INTO dim_category VALUES (10, 'Stationery'), (20, 'Kitchen');
INSERT INTO dim_product_sf VALUES (1, 'Notebook', 10), (2, 'Mug', 20);
INSERT INTO fact_sales VALUES (1, 8.00), (1, 4.00), (2, 6.50);

SELECT p.category_name, SUM(f.amount) AS revenue    -- star: one join
FROM fact_sales f
JOIN dim_product_star p ON p.product_key = f.product_key
GROUP BY p.category_name ORDER BY 1;
SELECT c.category_name, SUM(f.amount) AS revenue    -- snowflake: two joins
FROM fact_sales f
JOIN dim_product_sf p ON p.product_key = f.product_key
JOIN dim_category c   ON c.category_key = p.category_key
GROUP BY c.category_name ORDER BY 1;
