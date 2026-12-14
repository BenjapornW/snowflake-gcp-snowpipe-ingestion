# ❄️ Snowflake & Google Cloud Storage (GCS) Pipeline

![Project Cover](img/gcs-project-cover.png)

A simple data engineering project showing how to connect **Google Cloud Storage (GCS)** to **Snowflake** to load **JSON** files manually and automate **CSV** loading with **Snowpipe** and **GCP Pub/Sub**.

## 🏗️ How It Works

![Architecture Diagram](img/gcs-snowflake-architecture.svg)

1. **📄 Manual JSON Load:** GCS Bucket (`<your-gcs-bucket>`) ➡️ External Stage ➡️ `COPY INTO` ➡️ `RAW.GCP.JSON` table
2. **⚡ Automated CSV Load:** GCS Bucket ➡️ GCP Pub/Sub (`snowpipe-topic` & `snowpipe_subscription`) ➡️ Snowpipe (`AUTO_INGEST = TRUE`) ➡️ `RAW.GCP.CSV` table

## 📁 Project Files

![Project Files](img/snowpipe-project-cover-purple.png)

* `setup_gcp_snowflake_integration.sql` – Sets up the database (`RAW`), schema (`GCP`), warehouse (`DEVELOPMENT`), and GCS storage integration.
* `load_json_from_gcs_stage.sql` – Creates the external stage, JSON table, and loads JSON data manually.
* `setup_gcp_pubsub_notification_integration.sql` – Connects Snowflake to the GCP Pub/Sub subscription.
* `setup_csv_pipe_auto_ingest.sql` – Auto-detects the CSV schema, creates the table, and starts Snowpipe.
* `cleanup.sql` – Drops all Snowflake tables, pipes, stages, and integrations after testing.

## 🛠️ Quick Setup Summary

* **☁️ GCP:** Created a GCS bucket (`<your-gcs-bucket>`), configured custom storage permissions, and linked a Pub/Sub topic/subscription to Snowflake's service accounts.
* **❄️ Snowflake:** Created `RAW.GCP` objects, `gcp_integration` (storage), and `gcp_notification_integration` (Pub/Sub) running on an `XSMALL` warehouse.

> 🔒 **Note:** Personal details (bucket name and GCP Project ID) have been replaced with `<your-gcs-bucket>` and `<your-gcp-project-id>`. Update these placeholders before running the scripts.

