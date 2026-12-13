-- Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
-- 1.10 Transactions. PostgreSQL: run after 1-0-sample-data.sql.

CREATE TABLE acct (id int PRIMARY KEY, bal int CHECK (bal >= 0));
INSERT INTO acct VALUES (1, 100), (2, 0);
BEGIN;
UPDATE acct SET bal = bal - 30 WHERE id = 1;
UPDATE acct SET bal = bal + 30 WHERE id = 2;
COMMIT;
BEGIN;
UPDATE acct SET bal = bal - 500 WHERE id = 1;   -- violates the CHECK
ROLLBACK;
