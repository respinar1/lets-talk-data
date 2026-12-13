-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 1.5 Natural vs Surrogate Keys
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE dim_student (
    student_key  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,   -- the number the school issues
    email        TEXT NOT NULL UNIQUE,                           -- the natural key, kept for lookup
    name         TEXT
);
INSERT INTO dim_student (email, name) VALUES ('ana@example.com', 'Ana Ruiz')
ON CONFLICT (email) DO NOTHING;                -- the same student arrives again: ignored
INSERT INTO dim_student (email, name) VALUES ('ana@example.com', 'Ana Ruiz')
ON CONFLICT (email) DO NOTHING;
UPDATE dim_student SET email = 'ana.ruiz@example.com' WHERE email = 'ana@example.com';   -- the natural key changes
SELECT student_key, email FROM dim_student;    -- the surrogate key is still 1
SELECT md5('ana@example.com') AS hash_key;     -- a hash key: the same input always gives the same output
