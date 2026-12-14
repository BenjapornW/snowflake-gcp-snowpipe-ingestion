/*
    Cleanup Script: Snowflake & GCS Ingestion Pipeline
    Removes all pipes, tables, stages, file formats, database,
    warehouse, and integrations created during the setup.
*/

-- 1. Drop schema-level objects (Snowpipe, tables, stage, file formats)
use role sysadmin;
use database raw;
use schema gcp;

drop pipe if exists raw.gcp.csv;
drop table if exists raw.gcp.csv;
drop table if exists raw.gcp.json;
drop stage if exists raw.gcp.gcp;
drop file format if exists raw.gcp.infer;
drop file format if exists raw.gcp.json;

-- 2. Drop database and compute warehouse
drop database if exists raw;
drop warehouse if exists development;

-- 3. Drop account-level integrations
use role accountadmin;

drop integration if exists gcp_notification_integration;
drop integration if exists gcp_integration;
