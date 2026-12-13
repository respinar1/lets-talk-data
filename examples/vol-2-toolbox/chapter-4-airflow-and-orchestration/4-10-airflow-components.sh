#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.10 Airflow Architecture: start each component (reference)
# Needs Apache Airflow 3. Not run before publication: see the note in the book.

airflow db migrate          # create or upgrade the metadata database tables
airflow api-server          # the UI and API
airflow scheduler           # schedules runs and queues tasks
airflow dag-processor       # parses Dag files
airflow triggerer           # only if deferrable operators are used
