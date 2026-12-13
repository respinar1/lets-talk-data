-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 8.4 Communicating in the Interview
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE answer (part TEXT, example TEXT);
INSERT INTO answer VALUES
 ('Assumption', 'I will assume the source is a relational database and data is needed by 7 a.m.'),
 ('Answer', 'A daily batch loads raw files, then dbt builds a star schema.'),
 ('Reason', 'Daily freshness is enough, and batch is simple and cheap.'),
 ('Reliability', 'Loads are idempotent merges, so a retry is safe.'),
 ('Check', 'Does that match what you had in mind, or is freshness tighter?');
SELECT * FROM answer;
