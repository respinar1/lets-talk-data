-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.6 Append vs Overwrite vs Merge
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE receipts         (receipt_date DATE, receipt_id INT, amount NUMERIC);   -- the receipts drawers
CREATE TABLE staging_receipts (receipt_date DATE, receipt_id INT, amount NUMERIC);   -- the freshly printed copy
INSERT INTO staging_receipts VALUES ('2026-12-04', 1, 10), ('2026-12-04', 2, 12);
INSERT INTO receipts VALUES ('2026-12-03', 1, 5), ('2026-12-04', 1, 9);               -- old content for two days
BEGIN;                                                          -- open the swap as one unit of work
DELETE FROM receipts WHERE receipt_date = '2026-12-04';         -- pull out that day's drawer
INSERT INTO receipts (receipt_date, receipt_id, amount)
SELECT receipt_date, receipt_id, amount
FROM staging_receipts                                           -- the freshly printed copy
WHERE receipt_date = '2026-12-04';                              -- put back only that day
COMMIT;                                                         -- both steps become permanent together

CREATE TABLE customer_cards (customer_id INT PRIMARY KEY, address TEXT);   -- the card drawer
CREATE TABLE staging_cards  (customer_id INT, address TEXT);               -- the incoming papers
INSERT INTO customer_cards VALUES (1, '12 Oak St');
INSERT INTO staging_cards  VALUES (1, '9 Pine Ave'), (2, '4 Elm Rd');
MERGE INTO customer_cards AS c                                  -- the drawer being updated
USING staging_cards AS s                                        -- the incoming papers
ON c.customer_id = s.customer_id                                -- find the folder by its stable key
WHEN MATCHED THEN
    UPDATE SET address = s.address                              -- found: correct the card
WHEN NOT MATCHED THEN
    INSERT (customer_id, address)
    VALUES (s.customer_id, s.address);                          -- not found: start a new card
