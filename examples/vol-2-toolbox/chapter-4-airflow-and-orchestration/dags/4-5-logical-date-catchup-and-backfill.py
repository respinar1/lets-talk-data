# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.5 Logical Date, Catchup and Backfill
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG, CronDataIntervalTimetable
from airflow.providers.standard.operators.bash import BashOperator
# each run covers one day
timetable = CronDataIntervalTimetable("@daily", timezone="UTC")
with DAG("box_office", start_date=datetime.datetime(2026, 1, 1),
         schedule=timetable, catchup=False) as dag:
    BashOperator(
        task_id="count_sales",
        # the templated date comes from the run, not from the clock
        bash_command="echo counting sales for {{ ds }}",
    )
