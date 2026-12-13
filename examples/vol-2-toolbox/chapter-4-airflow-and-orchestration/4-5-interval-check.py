# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.5 Logical Date, Catchup and Backfill: a check that runs without Airflow

# a check that runs without Airflow: three daily intervals
import datetime
start = datetime.date(2026, 12, 1)
intervals = [(start + datetime.timedelta(d), start + datetime.timedelta(d + 1)) for d in range(3)]
for a, b in intervals:
    print(a, "to", b)
