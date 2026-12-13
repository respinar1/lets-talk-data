-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 8.2 A Design Framework
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE design (step INT, topic TEXT, decision TEXT);
INSERT INTO design VALUES
 (1, 'Clarify', 'Finance, next-morning freshness, matches the ledger'),
 (2, 'Flow', 'App database -> raw files -> staging -> marts -> dashboard'),
 (3, 'Storage and models', 'Columnar warehouse, date partitions, star schema'),
 (4, 'Reliability and quality', 'Idempotent merge loads, retries with backoff, reconciliation test'),
 (5, 'Operations and cost', 'Orchestrated daily run, failure alerts, dry run and bytes limit'),
 (6, 'Trade-offs', 'Batch over streaming for cost; revisit if freshness needs rise');
SELECT * FROM design ORDER BY step;
