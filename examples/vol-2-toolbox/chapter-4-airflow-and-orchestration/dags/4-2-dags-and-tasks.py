# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.2 DAGs and Tasks
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import dag, task
@dag(start_date=datetime.datetime(2026, 1, 1), schedule="@daily", catchup=False)
def play():
    @task
    def build_set():
        print("building the set")
    @task
    def raise_lights():
        print("lights up")
    build_set() >> raise_lights()
play()    # calling the decorated function registers the Dag
