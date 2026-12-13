-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 4.3 Staging Models
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE raw_customers ("CustId" TEXT, "Full_Name" TEXT, "SignupDT" TEXT);
INSERT INTO raw_customers VALUES ('C1', ' Ana Ruiz ', '2026-11-30'), ('C2', 'ben ortiz', '2026-12-01');
CREATE VIEW stg_customers AS                       -- the mailroom tray
SELECT "CustId"           AS customer_id,          -- rename to a consistent style
       TRIM("Full_Name")  AS full_name,            -- remove stray spaces; the spelling stays as it was
       "SignupDT"::date   AS signup_date           -- cast text to a date
FROM raw_customers;
SELECT COUNT(*) AS signed_up_since_dec_1
FROM stg_customers WHERE signup_date >= '2026-12-01';   -- downstream queries use the clean names
