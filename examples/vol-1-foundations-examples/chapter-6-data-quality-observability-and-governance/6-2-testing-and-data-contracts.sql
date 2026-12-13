-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 6.2 Testing and Data Contracts
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE suppliers (supplier_id INT PRIMARY KEY);
CREATE TABLE cartons (carton_id INT, supplier_id INT);
INSERT INTO suppliers VALUES (1), (2);
INSERT INTO cartons VALUES (10, 1), (11, 2), (12, 9);
SELECT c.*                                                   -- a passing test returns zero rows
FROM cartons c
LEFT JOIN suppliers s USING (supplier_id)
WHERE s.supplier_id IS NULL;
