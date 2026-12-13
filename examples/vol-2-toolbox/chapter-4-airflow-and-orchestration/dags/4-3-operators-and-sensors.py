# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.3 Operators and Sensors
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.sensors.filesystem import FileSensor
from airflow.providers.standard.operators.bash import BashOperator
with DAG("wait_for_actor", start_date=datetime.datetime(2026, 1, 1),
         schedule="@daily", catchup=False) as dag:
    actor_arrived = FileSensor(
        task_id="actor_arrived",
        filepath="/data/actor.ready",
        poke_interval=60,                          # check every 60 seconds
        timeout=3600,                              # give up after one hour
        mode="reschedule",                         # free the slot between checks
    )
    start_scene = BashOperator(task_id="start_scene", bash_command="echo action")
    actor_arrived >> start_scene
