#!/usr/bin/env bash
# Let's Talk Data: A Data Engineering Study Guide, Volume 2: The Toolbox
# 4.5 Logical Date, Catchup and Backfill: the backfill command
# Needs Apache Airflow 3. Not run before publication: see the note in the book.

airflow backfill create --dag-id box_office --from-date 2026-12-01 --to-date 2026-12-03
