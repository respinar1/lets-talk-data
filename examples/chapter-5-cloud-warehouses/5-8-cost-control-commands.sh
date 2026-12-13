# Estimate the bytes first: nothing runs and nothing is charged
bq query --use_legacy_sql=false --dry_run \
  'SELECT receipt_date, SUM(amount) FROM `my_project.sales_dataset.receipts`
   WHERE receipt_date BETWEEN "2026-12-01" AND "2026-12-07" GROUP BY receipt_date'
# Run it, and fail the job if it would process more than about 1 GB
bq query --use_legacy_sql=false --maximum_bytes_billed=1000000000 \
  'SELECT receipt_date, SUM(amount) FROM `my_project.sales_dataset.receipts`
   WHERE receipt_date BETWEEN "2026-12-01" AND "2026-12-07" GROUP BY receipt_date'

