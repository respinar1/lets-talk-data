-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 8.3 Trade-Offs and Common Patterns
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE tradeoffs (choice TEXT, gain TEXT, cost TEXT, pick_when TEXT);
INSERT INTO tradeoffs VALUES
 ('Streaming', 'Seconds-old data', 'Higher cost and complexity', 'A decision cannot wait'),
 ('Daily batch', 'Simple and cheap', 'Data is a day old', 'Reports are read next morning'),
 ('Full refresh', 'Easy to reason about', 'Slow on large tables', 'The table is small'),
 ('Incremental', 'Fast and cheap', 'Needs watermarks and lookback', 'The table is large');
SELECT choice, pick_when FROM tradeoffs;
