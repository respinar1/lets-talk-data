-- Let's Talk Data: A Data Engineering Study Guide
-- Volume 1: The Foundations
-- 3.5 DAGs
-- PostgreSQL. Run on an empty database, top to bottom.

CREATE TABLE tasks (task TEXT PRIMARY KEY);
CREATE TABLE edges (upstream TEXT, downstream TEXT);        -- an arrow from one task to another
INSERT INTO tasks VALUES ('chop'), ('saute'), ('boil'), ('pasta'), ('plate');
INSERT INTO edges VALUES ('chop', 'saute'), ('boil', 'pasta'), ('saute', 'plate'), ('pasta', 'plate');
WITH RECURSIVE levels (task, depth) AS (
    SELECT task, 0 FROM tasks
    WHERE task NOT IN (SELECT downstream FROM edges)        -- tasks with no upstream start at level 0
    UNION ALL
    SELECT e.downstream, l.depth + 1
    FROM levels l JOIN edges e ON e.upstream = l.task       -- each step down adds one level
)
SELECT task, MAX(depth) AS run_level                        -- a task waits for its longest path
FROM levels GROUP BY task ORDER BY run_level, task;
