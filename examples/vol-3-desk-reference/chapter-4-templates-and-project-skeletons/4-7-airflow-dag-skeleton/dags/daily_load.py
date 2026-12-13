# [R] for dates and durations
import datetime
# [R] Airflow 3 imports
from airflow.sdk import DAG, CronDataIntervalTimetable
# [R] run a command
from airflow.providers.standard.operators.bash import BashOperator
# [O] wait for a file
from airflow.providers.standard.sensors.filesystem import FileSensor
# [O] settings shared by every task
default_args = {
    # [O] extra attempts after a failure
    "retries": 3,
    # [O] pause between attempts
    "retry_delay": datetime.timedelta(minutes=2),
    # [O] lengthen the pause each time
    "retry_exponential_backoff": True,
    # [O] stop a task that hangs
    "execution_timeout": datetime.timedelta(minutes=30),
}
# each run covers one day of data; the run happens after that day ends
# [R] schedule and time zone
timetable = CronDataIntervalTimetable("0 2 * * *", timezone="UTC")
# [R] the Dag object
with DAG(
    # [R] unique name
    dag_id="daily_load",
    # [R] first date the Dag may cover
    start_date=datetime.datetime(2026, 1, 1),
    # [R] when runs happen
    schedule=timetable,
    # [O] do not create runs for past dates
    catchup=False,
    # [O] apply the shared settings
    default_args=default_args,
    # [O] label in the UI
    tags=["example"],
) as dag:
    # [O] wait until input exists
    wait_for_file = FileSensor(
        # [R] unique inside this Dag
        task_id="wait_for_file",
        # [R] {{ ds }} is the run's date
        filepath="/data/incoming/{{ ds }}.csv",
        # [O] check every 60 seconds
        poke_interval=60,
        # [O] give up after an hour
        timeout=60 * 60,
    )
    # [R] the work
    load = BashOperator(
        task_id="load",
        # [R] rerunnable command
        bash_command="python -m pipeline.load --date {{ ds }}",
    )
    # [O] transform with dbt
    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command="cd /opt/dbt_project && dbt run --vars '{\"run_date\": \"{{ ds }}\"}'",
    )
    # [O] test before anything downstream
    dbt_test = BashOperator(
        task_id="dbt_test",
        bash_command="cd /opt/dbt_project && dbt test",
    )
    # [R] the order of the tasks
    wait_for_file >> load >> dbt_run >> dbt_test
