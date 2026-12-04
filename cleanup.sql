-- Removes everything created in Advanced Data Engineering with Snowflake
-- (Modules 1 and 2). Run as ACCOUNTADMIN.
USE ROLE accountadmin;

-- Module 2: alert, notification integration, account telemetry settings
-- (restores the default event table, SNOWFLAKE.TELEMETRY.EVENTS)
ALTER ALERT IF EXISTS staging_tasty_bytes.telemetry.order_data_quality_alert SUSPEND;
DROP NOTIFICATION INTEGRATION IF EXISTS email_notification_int;
ALTER ACCOUNT UNSET EVENT_TABLE;
ALTER ACCOUNT UNSET LOG_LEVEL;

-- Module 1: DCM projects (dropping a project removes only its metadata and
-- deployment history, so the environments are dropped below)
DROP DCM PROJECT IF EXISTS course_repo.public.hamburg_pipeline_staging;
DROP DCM PROJECT IF EXISTS course_repo.public.hamburg_pipeline_prod;
DROP DATABASE IF EXISTS course_repo;

-- Module 1: staging and production environments
-- (includes the stream, stored procedures, dynamic table, views, functions,
-- Streamlit app, telemetry schema, and event table)
DROP DATABASE IF EXISTS staging_tasty_bytes;
DROP DATABASE IF EXISTS prod_tasty_bytes;
DROP WAREHOUSE IF EXISTS staging_build_wh;
DROP WAREHOUSE IF EXISTS prod_build_wh;

-- Module 1: GitHub Actions service user and data engineering role
DROP USER IF EXISTS tb_data_engineer_svc;
DROP ROLE IF EXISTS tb_data_engineer_rl;
