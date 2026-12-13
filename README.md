<p align="center">
  <img src="assets/cover.jpg" alt="Cover of Let's Talk Data, Volume 1: The Foundations" width="320">
</p>

<h1 align="center">Let’s Talk Data</h1>
<p align="center"><b>A Data Engineering Study Guide</b><br>by Ryan A. Espinal</p>

<p align="center">
  <a href="#read-a-free-topic">Read a free topic</a> ·
  <a href="../../releases/tag/vol-1-v1.0">Download the free Chapter 1</a> ·
  <a href="#run-the-examples">Run the examples</a> ·
  <a href="#get-the-full-guide">Get the full guide</a>
</p>

---

Data engineering explained three ways: in the words an interviewer listens for, in plain language, and as an everyday picture you can hold in your head. Every topic ends with a small example you can run.

I wrote these notes while moving from data analyst into data engineering, because I could not find a mentor who could explain the concepts, explain them again more simply, and help me understand them well enough to teach someone else. This repository holds the runnable examples and a free sample of the guide.

## Who it is for

- **Analysts** moving into data engineering
- **Aspiring data engineers** preparing for interviews
- **Students** who want a structured study guide

You should be comfortable with basic SQL. Everything else is explained from the start.

## How every topic works

Each of the 56 topics in Volume 1 follows the same four steps, so you always know where you are.

| Step | What you get |
| --- | --- |
| **1. Goal** | The term three ways: an interview version, a simplified version, and a picture |
| **2. Why** | The problem the concept solves, and the payoff of using it |
| **3. Study** | The 20% that carries 80% of the value: key terms, each with a definition and a picture |
| **4. Build** | A worked example you can run, with the reasoning behind each choice |

Topics are tagged ★★★ must know, ★★ should know, and ★ good to know, so you can study the essentials first.

## Read a free topic

Here is topic 2.4 from Volume 1, shortened slightly for this page.

> ### 2.4 Idempotency ★★★
>
> **Interview version:** An operation is idempotent if running it once or many times leaves the system in the same final state. In pipelines, it means a retry after a failure cannot create duplicates or change results.
>
> **Simplified:** Idempotent means “doing it again doesn’t change the answer.” If a job stops halfway and you run it again, nothing gets counted twice.
>
> **Picture it:** Pressing 2 in an elevator always brings you to the second floor. Press it once or ten times and you are still on the second floor.
>
> **Rule of thumb:** Run the same input again, and the result stays the same as after the first run.
>
> #### Why it matters
>
> **The problem:** Pipelines fail and get retried. If a retry duplicates rows or double-counts values, the data is wrong and no error appears.
>
> **Picture the problem:** The elevator has an “up one floor” button instead of a floor number. You press it, the doors jam, and you aren’t sure it registered, so you press it again. Now you are on the third floor and you wanted the second.
>
> **The payoff:** With an idempotent job, recovery is “run it again.” Nobody investigates, and nobody does manual cleanup.
>
> #### Study: one guest book, four terms
>
> - **Append** adds new rows without touching existing ones. *Not idempotent:* a rerun adds the same rows again. Signing the guest book twice puts your name on it twice.
> - **Overwrite** replaces a table or partition with a fresh copy. *Idempotent:* the clerk rewrites the whole page from the day’s list, so five rewrites still leave one page.
> - **Merge / upsert** looks each row up by its key, updating it if found and inserting it if not. *Idempotent:* sign in ten times and you still have one line.
> - **Key** is the column that uniquely identifies a row, such as `guest_id`. It must be stable. Write “Maria Garcia” one day and “M. Garcia” the next, and the clerk adds a second line.
>
> #### Build
>
> ```sql
> CREATE TABLE guest_book (
>     guest_id  TEXT PRIMARY KEY,   -- the guest number on the badge
>     name      TEXT,
>     phone     TEXT
> );
>
> INSERT INTO guest_book (guest_id, name, phone)
> VALUES ('g1', 'Maria Garcia', '555-0100')
> ON CONFLICT (guest_id)            -- this guest number is already in the book
> DO UPDATE SET                     -- so correct the existing line
>     name  = EXCLUDED.name,        -- EXCLUDED = the row you tried to insert
>     phone = EXCLUDED.phone;
> ```
>
> | Run | What the clerk sees | What happens | Lines in book |
> | --- | --- | --- | --- |
> | Run 1 | None of the 100 guest numbers are in the book | Each one gets a new line | 100 |
> | Crash at guest 60 | Guests 1 to 60 are written | The job stops | 60 |
> | Retry (Run 2) | 1 to 60 are found, 61 to 100 are not | 1 to 60 are corrected to the same values, 61 to 100 are added | 100 |
> | Run 3 | All 100 are found | All 100 are corrected to the same values | 100 |
>
> Recovery is “run it again,” with no cleanup. With an unstable key such as a timestamp, Run 2 would find nothing and add 100 more lines, leaving every guest in the book twice.

The full volume has 55 more topics in this format. [Download Chapter 1 free](../../releases/tag/vol-1-v1.0) to read eight more.

## What’s in Volume 1: The Foundations

8 chapters, 56 topics, about 140 pages. Click a chapter to see its topics.

<details>
<summary><b>Chapter 1: Data Modeling</b></summary>

- 1.1 Facts and Dimensions ★★★
- 1.2 Grain ★★★
- 1.3 Star Schema vs Snowflake Schema ★★★
- 1.4 Normalization vs Denormalization ★★
- 1.5 Natural vs Surrogate Keys ★★
- 1.6 Slowly Changing Dimensions ★★★
- 1.7 Conformed Dimensions ★
- 1.8 Modeling for the Warehouse ★★

</details>

<details>
<summary><b>Chapter 2: Runtime and Reliability</b></summary>

- 2.1 Programs vs Services ★★
- 2.2 ACID ★★★
- 2.3 Write-Ahead Logging ★★
- 2.4 Idempotency ★★★
- 2.5 The Uncertainty Window ★★
- 2.6 Append vs Overwrite vs Merge ★★★
- 2.7 Partial vs Missing Data ★★
- 2.8 Retries and Backoff ★★★
- 2.9 At-Least-Once vs Exactly-Once ★★

</details>

<details>
<summary><b>Chapter 3: Data Architecture</b></summary>

- 3.1 Batch vs Streaming ★★★
- 3.2 ETL vs ELT ★★
- 3.3 Data Lake, Warehouse and Lakehouse ★★
- 3.4 Medallion Architecture ★★★
- 3.5 DAGs ★★★
- 3.6 File Formats: CSV, JSON and Parquet ★★
- 3.7 Schema Evolution ★★

</details>

<details>
<summary><b>Chapter 4: Transformation Engineering</b></summary>

- 4.1 Analytical vs Engineering SQL ★★
- 4.2 Modular CTE Design ★★★
- 4.3 Staging Models ★★
- 4.4 Full Refresh vs Incremental ★★★
- 4.5 Watermarks ★★★
- 4.6 Lookback Windows ★★
- 4.7 Late-Arriving Data ★★
- 4.8 Data Quality Tests ★★★
- 4.9 dbt: Models, ref() and Docs ★★

</details>

<details>
<summary><b>Chapter 5: Cloud Warehouses</b></summary>

- 5.1 Row vs Columnar Storage ★★★
- 5.2 Distributed Execution ★★
- 5.3 BigQuery Architecture ★★
- 5.4 Jobs and Slots ★★
- 5.5 IAM and Least Privilege ★★★
- 5.6 Partitioning ★★★
- 5.7 Clustering ★★
- 5.8 Cost Control ★★★
- 5.9 Materialized Views ★

</details>

<details>
<summary><b>Chapter 6: Data Quality, Observability and Governance</b></summary>

- 6.1 Data Quality Dimensions ★★★
- 6.2 Testing and Data Contracts ★★
- 6.3 Observability ★★
- 6.4 Governance and Ownership ★
- 6.5 PII and Privacy ★★

</details>

<details>
<summary><b>Chapter 7: Streaming and Distributed Systems</b></summary>

- 7.1 Logs and Message Brokers ★★
- 7.2 Partitions and Ordering ★★
- 7.3 Offsets and Delivery Guarantees ★★★
- 7.4 Event Time, Windows and Watermarks ★★★
- 7.5 Consistency and the CAP Theorem ★★

</details>

<details>
<summary><b>Chapter 8: Design and Interview Framework</b></summary>

- 8.1 Clarifying Requirements ★★★
- 8.2 A Design Framework ★★★
- 8.3 Trade-Offs and Common Patterns ★★
- 8.4 Communicating in the Interview ★★

</details>

## The series

| Volume | Title | What it covers | Free sample |
| --- | --- | --- | --- |
| 1 | **The Foundations** | Data engineering concepts (this page) | [Chapter 1](../../releases/tag/vol-1-v1.0) |
| 2 | The Toolbox | Shell, Git and GitHub, Docker, Airflow and dbt | [Chapter 1](../../releases/tag/vol-2-v1.0) |
| 3 | The Desk Reference | SQL, Python libraries, a command reference, templates and a glossary | [Chapter 1](../../releases/tag/vol-3-v1.0) |
| 4 | Practice and Solutions | 310 multiple-choice problems on Volumes 1 to 3, with explained solutions | [Volume 1, Chapter 1 problems and solutions](../../releases/tag/vol-4-v1.0) |

## Get the full guide

<!-- Replace this paragraph with your store links when the store is live. -->
Each volume is sold on its own, or all four together as a bundle. Store links are coming soon. In the meantime, every volume has a free sample: see [The series](#the-series).

## Run the examples

Every code example in the series is in the [`examples`](examples) folder, with one folder per volume and one folder per chapter inside it. Each file name starts with its topic number, so `1-1-facts-and-dimensions.sql` is topic 1.1.

| Folder | What's in it |
| --- | --- |
| [`examples/vol-1-foundations`](examples/vol-1-foundations) | PostgreSQL examples for every Volume 1 topic, plus a few BigQuery, Docker Compose, Airflow and dbt files |
| [`examples/vol-2-toolbox`](examples/vol-2-toolbox) | Shell, Git, Docker and Airflow examples for Volume 2. Run them in an empty scratch folder, because they create and delete files |
| [`examples/vol-3-desk-reference`](examples/vol-3-desk-reference) | The Volume 3 SQL reference with its sample data, Python examples, commands, and ready-to-copy templates |

Volume 4 is a practice book, so it has no example files.

1. Download this repository: click **Code**, then **Download ZIP**, and unzip it. Or run `git clone https://github.com/respinar1/lets-talk-data.git`.
2. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/).
3. In this folder, start PostgreSQL 16 and open a SQL prompt:

   ```
   docker compose up -d
   docker compose exec postgres psql -U postgres
   ```

4. Run a topic on its own empty database:

   ```
   CREATE DATABASE topic_1_1;
   \c topic_1_1
   \i /examples/vol-1-foundations/chapter-1-data-modeling/1-1-facts-and-dimensions.sql
   ```

   To start over: `\c postgres`, then `DROP DATABASE topic_1_1;`

| File ending | What it is | Where to run it |
| --- | --- | --- |
| `.sql` | PostgreSQL | The SQL prompt above |
| `-bigquery.sql` | BigQuery SQL | The BigQuery console (the free sandbox works). Replace `my_project` and the dataset names |
| `-commands.sh` | Google Cloud commands | A terminal with the Google Cloud CLI |
| `.yml`, `.py` | Docker Compose, dbt and Airflow files | Read them alongside the book |

Topic 3.3 includes a statement that is meant to fail. The SQL prompt shows the error and carries on.

For the Volume 3 SQL reference, load its sample data once, then run any example in any order:

```
CREATE DATABASE desk_reference;
\c desk_reference
\i /examples/vol-3-desk-reference/chapter-1-sql-reference/1-0-sample-data.sql
```

## About the author

Ryan A. Espinal is a data analyst with more than five years of experience in health marketing, working with Excel, SQL, Python and BigQuery (GCP). He wrote *Let’s Talk Data* while preparing for his own move into data engineering, turning his study notes into the guide he wished he’d had.

[LinkedIn](https://www.linkedin.com/in/respinar/) · [GitHub](https://github.com/respinar1) · espinar22@proton.me

## Feedback and corrections

Found a mistake, or know a clearer way to explain something? [Report an error](../../issues/new?template=report-an-error.yml) or [suggest a topic](../../issues/new?template=suggest-a-topic.yml). Corrections are released as new versions of the book.

## License

The example files are free to use under the [MIT License](LICENSE). The book itself is copyrighted and is not included in this repository, apart from the free samples in [Releases](../../releases).
