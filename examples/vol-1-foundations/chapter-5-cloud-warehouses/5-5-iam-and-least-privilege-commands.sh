# The pipeline's service account may run jobs in the project, and can write only where it is granted separately
gcloud projects add-iam-policy-binding my-project \
  --member="serviceAccount:etl@my-project.iam.gserviceaccount.com" \
  --role="roles/bigquery.jobUser"

