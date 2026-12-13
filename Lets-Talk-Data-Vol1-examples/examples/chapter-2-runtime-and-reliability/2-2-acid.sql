-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.2 ACID
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE accounts (
    account_id  TEXT PRIMARY KEY,                      -- the account number
    balance     NUMERIC NOT NULL CHECK (balance >= 0)  -- the bank's rule: never below zero
);
INSERT INTO accounts VALUES ('savings', 300), ('checking', 0);
BEGIN;                                                              -- open the transfer slip
UPDATE accounts SET balance = balance - 100 WHERE account_id = 'savings';   -- take $100 from savings
UPDATE accounts SET balance = balance + 100 WHERE account_id = 'checking';  -- put $100 in checking
COMMIT;                                                             -- stamp the slip: both changes become permanent together
