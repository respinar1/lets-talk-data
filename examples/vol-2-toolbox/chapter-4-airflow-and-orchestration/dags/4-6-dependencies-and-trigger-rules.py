# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.6 Dependencies and Trigger Rules
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
with DAG("show_night", start_date=datetime.datetime(2026, 1, 1),
         schedule="@daily", catchup=False) as dag:
    scene_one = BashOperator(task_id="scene_one", bash_command="echo scene one")
    scene_two = BashOperator(task_id="scene_two", bash_command="exit 1")   # fails on purpose
    curtain_call = BashOperator(task_id="curtain_call", bash_command="echo bows")
    clean_up = BashOperator(
        task_id="clean_up",
        bash_command="echo stage cleared",
        trigger_rule="all_done",       # run whatever happened upstream
    )
    scene_one >> scene_two >> curtain_call
    [scene_two, curtain_call] >> clean_up
