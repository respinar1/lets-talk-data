# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.8 Idempotent Tasks and Passing Data
# Needs Apache Airflow 3. Not run before publication: see the note in the book. Put this file in your Airflow dags folder.

import datetime
from airflow.sdk import dag, task
@dag(start_date=datetime.datetime(2026, 1, 1), schedule=None)
def box_office_pointer():
    @task
    def write_sheet(day: str) -> str:
        return f"s3://tickets/{day}/sheet.parquet"      # a pointer, pushed as an XCom
    @task
    def check_sheet(path: str):
        print("checking", path)                          # path was pulled from the XCom
    check_sheet(write_sheet("2026-12-01"))
box_office_pointer()
