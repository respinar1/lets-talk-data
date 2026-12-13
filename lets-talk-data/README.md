# Let's Talk Data: A Data Engineering Study Guide

Runnable examples for *Let's Talk Data*, by Ryan A. Espinal.
Every code example in the book is here as a file, so you can run it without copying from the PDF.

## Get started

1. Download this repository: click **Code**, then **Download ZIP**, and unzip it.
   Or, with Git: `git clone https://github.com/respinar1/lets-talk-data.git`
2. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/).
3. In this folder, start PostgreSQL 16:

   ```
   docker compose up -d
   ```

4. Open a SQL prompt:

   ```
   docker compose exec postgres psql -U postgres
   ```

## Run a topic

Each file runs from top to bottom on an empty database. In the SQL prompt:

```
CREATE DATABASE topic_1_1;
\c topic_1_1
\i /examples/chapter-1-data-modeling/1-1-facts-and-dimensions.sql
```

Compare the results with the topic's Build walkthrough in the book. To start over:

```
\c postgres
DROP DATABASE topic_1_1;
```

## How the files are organized

`examples/` has one folder per chapter. Each file name starts with its topic number, so `1-1-facts-and-dimensions.sql` is topic 1.1.

| File ending | What it is | Where to run it |
| --- | --- | --- |
| `.sql` | PostgreSQL | The SQL prompt above |
| `-bigquery.sql` | BigQuery SQL | The BigQuery console (the free sandbox works). Replace `my_project` and the dataset names with your own |
| `-commands.sh` | Google Cloud command-line commands | A terminal with the Google Cloud CLI installed |
| `.yml`, `.py` | Docker Compose, dbt and Airflow files | Read them alongside the book |

Topic 3.3 includes a statement that is meant to fail. The SQL prompt shows the error and carries on.

## Found a mistake?

Please open an issue, or email espinar22@proton.me.

## License

The example files are free to use under the MIT License. The book itself is copyrighted and is not included here.
