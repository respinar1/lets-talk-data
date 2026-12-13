-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.3 Data Lake, Warehouse and Lakehouse
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE raw_landing (payload JSONB);              -- the storage room: accepts anything
INSERT INTO raw_landing VALUES ('{"user": "ana", "age": 31}'),
                               ('{"user": "ben", "age": "unknown"}');   -- a value that is not a number
CREATE TABLE people (user_name TEXT, age INT);         -- the reading room: structured and typed
INSERT INTO people
SELECT payload->>'user', (payload->>'age')::int
FROM raw_landing
WHERE payload->>'age' ~ '^[0-9]+$';                    -- only rows that pass the structure check move in
SELECT * FROM people;

-- Expected error: the typed table rejects a value that is not a number
INSERT INTO people VALUES ('ben', 'unknown');
