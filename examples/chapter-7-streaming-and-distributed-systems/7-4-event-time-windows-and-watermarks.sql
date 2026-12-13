-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 7.4 Event Time, Windows and Watermarks
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE scans (ticket INT, event_time TIMESTAMP, arrived TIMESTAMP);
INSERT INTO scans VALUES
 (1, '2026-12-06 09:10', '2026-12-06 09:10'),
 (2, '2026-12-06 09:55', '2026-12-06 10:05'),     -- late: scanned after 10:00
 (3, '2026-12-06 10:20', '2026-12-06 10:20');
SELECT date_trunc('hour', event_time) AS hour_by_event, COUNT(*) AS visitors
FROM scans GROUP BY 1 ORDER BY 1;                 -- ticket 2 counts in hour 9, where it belongs
SELECT date_trunc('hour', arrived) AS hour_by_arrival, COUNT(*) AS visitors
FROM scans GROUP BY 1 ORDER BY 1;                 -- ticket 2 counts in hour 10, which is wrong
