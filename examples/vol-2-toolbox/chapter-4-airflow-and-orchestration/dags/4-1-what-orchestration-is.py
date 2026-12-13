# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.1 What Orchestration Is
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
with DAG(
    dag_id="theatre_show",
    start_date=datetime.datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
) as dag:
    build_set = BashOperator(task_id="build_set", bash_command="echo building the set")
    raise_lights = BashOperator(task_id="raise_lights", bash_command="echo lights up")
    build_set >> raise_lights     # raise_lights runs only if build_set succeeds
