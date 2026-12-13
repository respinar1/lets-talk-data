# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.4 Scheduling and Cron: a check that runs without Airflow

# a check that runs without Airflow: which days does "1-5" cover?
import datetime
days = [datetime.date(2026, 12, d) for d in range(7, 14)]      # Mon 7 Dec to Sun 13 Dec
runs = [d.strftime("%a") for d in days if d.isoweekday() <= 5]  # 1-5 = Monday to Friday
print(runs)
