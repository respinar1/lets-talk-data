-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 5.2 Distributed Execution
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE votes (station TEXT, candidate TEXT);
INSERT INTO votes SELECT 'A', 'x' FROM generate_series(1, 10);
INSERT INTO votes SELECT 'A', 'y' FROM generate_series(1, 5);
INSERT INTO votes SELECT 'B', 'x' FROM generate_series(1, 5);
INSERT INTO votes SELECT 'B', 'y' FROM generate_series(1, 5);
INSERT INTO votes SELECT 'C', 'x' FROM generate_series(1, 60);
INSERT INTO votes SELECT 'C', 'y' FROM generate_series(1, 30);
WITH station_totals AS (                           -- each station counts its own ballots
    SELECT station, candidate, COUNT(*) AS n
    FROM votes GROUP BY station, candidate
)
SELECT candidate, SUM(n) AS total                  -- the central office adds the subtotals
FROM station_totals GROUP BY candidate ORDER BY candidate;
SELECT station, COUNT(*) AS ballots                -- skew check: how evenly is the work spread?
FROM votes GROUP BY station ORDER BY station;
