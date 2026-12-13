-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 8.1 Clarifying Requirements
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE requirements (question TEXT, answer TEXT, implies TEXT);
INSERT INTO requirements VALUES
 ('Who uses it?', 'Finance analysts', 'Daily revenue model, documented definitions'),
 ('How fresh?', 'Next morning is fine', 'Daily batch, no streaming'),
 ('How big?', '50 GB per day', 'Partition by date, columnar storage'),
 ('How right?', 'Must match the ledger', 'Reconciliation test, idempotent loads'),
 ('Constraints?', 'Small team, BigQuery already used', 'Managed services, dbt');
SELECT question, implies FROM requirements;
