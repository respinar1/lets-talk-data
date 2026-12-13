# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.11 dbt in Airflow
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG
from airflow.providers.standard.operators.bash import BashOperator
DBT = "cd /opt/dbt/theatre && dbt"
with DAG("set_builders", start_date=datetime.datetime(2026, 1, 1),
         schedule="@daily", catchup=False,
         default_args={"retries": 2, "retry_delay": datetime.timedelta(minutes=5)}) as dag:
    run_models = BashOperator(
        task_id="dbt_run",
        bash_command=DBT + " run --vars '{\"run_date\": \"{{ ds }}\"}'",
    )
    test_models = BashOperator(
        task_id="dbt_test",
        bash_command=DBT + " test",
    )
    publish = BashOperator(task_id="publish_report", bash_command="echo report published")
    run_models >> test_models >> publish     # publish only runs if the tests pass
