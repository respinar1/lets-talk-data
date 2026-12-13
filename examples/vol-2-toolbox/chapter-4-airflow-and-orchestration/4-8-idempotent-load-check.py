# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.8 Idempotent Tasks: the delete-then-insert idea, run with SQLite (no Airflow needed)

import sqlite3
con = sqlite3.connect(":memory:")
con.execute("CREATE TABLE sales (day TEXT, tickets INT)")
def load(day, tickets):
    # delete the interval, then insert it: safe to run more than once
    con.execute("DELETE FROM sales WHERE day = ?", (day,))
    con.execute("INSERT INTO sales VALUES (?, ?)", (day, tickets))
    con.commit()
load("2026-12-01", 40)
load("2026-12-01", 40)          # a retry or a backfill runs it again
load("2026-12-02", 55)
print(con.execute("SELECT COUNT(*), SUM(tickets) FROM sales").fetchone())
