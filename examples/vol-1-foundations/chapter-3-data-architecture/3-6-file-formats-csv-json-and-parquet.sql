-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.6 File Formats: CSV, JSON and Parquet
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE codes (code TEXT, loaded DATE, qty INT);
INSERT INTO codes VALUES ('007', '2026-12-01', 5), ('042', '2026-12-02', NULL);
COPY codes TO STDOUT WITH (FORMAT csv, HEADER);              -- the printed table: no types, an empty field for NULL
SELECT row_to_json(c) FROM codes c;                          -- the forms: one JSON record per row
