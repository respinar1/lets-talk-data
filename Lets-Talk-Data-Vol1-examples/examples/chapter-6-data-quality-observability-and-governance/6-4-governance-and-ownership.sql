-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 6.4 Governance and Ownership
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE catalog (
  dataset TEXT PRIMARY KEY, owner TEXT NOT NULL,
  definition TEXT NOT NULL, retention_days INT
);
INSERT INTO catalog VALUES
 ('daily_revenue', 'finance-data', 'Sum of receipt amounts per calendar day, in USD', 730),
 ('raw_events', 'platform-team', 'Unmodified events as received', 90);
SELECT dataset, owner, retention_days FROM catalog ORDER BY dataset;
