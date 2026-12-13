# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.4 Scheduling and Cron
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
with DAG(
    dag_id="weekday_show",
    start_date=datetime.datetime(2026, 1, 1),
    schedule="0 6 * * 1-5",          # 06:00 Monday to Friday, in the default UTC time zone
    catchup=False,
) as dag:
    BashOperator(task_id="open_doors", bash_command="echo doors open")
