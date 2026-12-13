# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.7 Retries, Timeouts and Alerts
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
def tell_stage_manager(context):
    print("task failed:", context["task_instance"].task_id)
default_args = {
    "retries": 3,
    "retry_delay": datetime.timedelta(minutes=2),
    "retry_exponential_backoff": True,
    "execution_timeout": datetime.timedelta(minutes=10),
    "on_failure_callback": tell_stage_manager,
}
with DAG("stagehand", start_date=datetime.datetime(2026, 1, 1),
         schedule="@daily", catchup=False, default_args=default_args) as dag:
    BashOperator(task_id="move_prop", bash_command="echo moving prop")
