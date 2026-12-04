/*--
database, schema and warehouse creation
--*/


-- create tasty_bytes database
DEFINE DATABASE {{env}}_tasty_bytes;


-- create raw_pos schema
DEFINE SCHEMA {{env}}_tasty_bytes.raw_pos;


-- create raw_customer schema
DEFINE SCHEMA {{env}}_tasty_bytes.raw_customer;


-- create harmonized schema
DEFINE SCHEMA {{env}}_tasty_bytes.harmonized;


-- create public schema (holds the file format and stage)
DEFINE SCHEMA {{env}}_tasty_bytes.public;


-- create analytics schema
DEFINE SCHEMA {{env}}_tasty_bytes.analytics;


-- create warehouse for ingestion
DEFINE WAREHOUSE {{env}}_build_wh
WITH
   WAREHOUSE_SIZE = 'xlarge'
   WAREHOUSE_TYPE = 'standard'
   AUTO_SUSPEND = 60
   AUTO_RESUME = TRUE
   INITIALLY_SUSPENDED = TRUE;


/*--
file format and stage creation
--*/


DEFINE FILE FORMAT {{env}}_tasty_bytes.public.csv_ff
type = 'csv';


DEFINE STAGE {{env}}_tasty_bytes.public.s3load
url = 's3://sfquickstarts/tasty-bytes-builder-education/'
file_format = {{env}}_tasty_bytes.public.csv_ff;
