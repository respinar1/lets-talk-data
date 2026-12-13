# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.9 Connections, Variables and Secrets
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import DAG, task, Variable
with DAG("key_cabinet", start_date=datetime.datetime(2026, 1, 1),
         schedule="@daily", catchup=False) as dag:
    @task
    def open_box_office():
        mode = Variable.get("box_office_mode", default="test")   # read inside the task
        print("using connection box_office_db in mode", mode)
        # an operator or hook would take conn_id="box_office_db"; the secret is never in this file
    open_box_office()
