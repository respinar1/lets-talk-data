-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 7.5 Consistency and the CAP Theorem
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE replica_a (account INT, balance INT);
CREATE TABLE replica_b (account INT, balance INT);
INSERT INTO replica_a VALUES (1, 100);
INSERT INTO replica_b VALUES (1, 100);
UPDATE replica_a SET balance = balance - 40 WHERE account = 1;   -- a withdrawal at branch A, while the line is down
SELECT a.balance AS branch_a, b.balance AS branch_b              -- the branches disagree
FROM replica_a a JOIN replica_b b USING (account);
UPDATE replica_b SET balance = (SELECT balance FROM replica_a WHERE account = 1) WHERE account = 1;   -- the sync
SELECT a.balance AS branch_a, b.balance AS branch_b
FROM replica_a a JOIN replica_b b USING (account);
