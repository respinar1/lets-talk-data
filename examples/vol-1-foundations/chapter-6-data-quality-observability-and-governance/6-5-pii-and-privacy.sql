-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 6.5 PII and Privacy
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE guests (guest_id INT, email TEXT, country TEXT);
INSERT INTO guests VALUES (1, 'ana@example.com', 'US'), (2, 'bo@example.org', 'CA');
CREATE VIEW guests_safe AS
SELECT guest_id,
       md5(email) AS email_hash,                    -- joinable, not readable (add a secret salt in practice)
       country
FROM guests;
SELECT * FROM guests_safe ORDER BY guest_id;
