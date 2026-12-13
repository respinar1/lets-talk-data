-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 7.1 Logs and Message Brokers
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE board (pos BIGSERIAL PRIMARY KEY, note TEXT);        -- the append-only log
INSERT INTO board (note) VALUES ('sale 1'), ('sale 2'), ('sale 3'), ('sale 4');
CREATE TABLE reader_position (reader TEXT PRIMARY KEY, last_read BIGINT);
INSERT INTO reader_position VALUES ('dashboard', 4), ('audit', 2);  -- each reader tracks its own place
SELECT r.reader, b.pos, b.note                                    -- what each reader has still to read
FROM reader_position r JOIN board b ON b.pos > r.last_read
ORDER BY r.reader, b.pos;
