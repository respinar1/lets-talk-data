-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 2.3 Write-Ahead Logging
-- PostgreSQL. Run on an empty database, top to bottom.

SHOW wal_level;               -- how much detail the log records ('replica' is the PostgreSQL default; 'logical' allows change streaming)
SELECT pg_current_wal_lsn();  -- the current position in the log (LSN = log sequence number)
