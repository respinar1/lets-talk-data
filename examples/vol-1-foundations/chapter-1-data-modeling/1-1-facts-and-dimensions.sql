-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.1 Facts and Dimensions
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE dim_product (
    product_key  INT PRIMARY KEY,      -- the catalogue number
    name         TEXT,                 -- the product's name
    category     TEXT                  -- the product's category
);
CREATE TABLE fact_sales (
    sale_date    DATE,                 -- when the sale happened
    product_key  INT REFERENCES dim_product (product_key),  -- the product code on the receipt line
    quantity     INT,                  -- measure: how many
    amount       NUMERIC               -- measure: how much money
);
INSERT INTO dim_product VALUES (1, 'Notebook', 'Stationery'), (2, 'Pen', 'Stationery'), (3, 'Mug', 'Kitchen');
INSERT INTO fact_sales VALUES
    ('2026-12-01', 1, 2, 8.00), ('2026-12-01', 3, 1, 6.50),
    ('2026-12-02', 2, 5, 7.50), ('2026-12-02', 1, 1, 4.00);
SELECT p.category, SUM(f.amount) AS revenue   -- add up the facts
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key   -- find each sale's catalogue entry
GROUP BY p.category;                          -- group by the dimension
