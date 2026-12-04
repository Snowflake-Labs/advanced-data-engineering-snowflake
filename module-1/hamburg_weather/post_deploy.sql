-- Loads the raw Tasty Bytes data into an environment after `snow dcm deploy`.
-- DCM definitions describe objects; loading data is an operation, so it runs here.
-- Run with: snow sql -f post_deploy.sql -D "env=STAGING" (or "env=PROD")

USE WAREHOUSE <% env %>_build_wh;


-- country table load
-- COPY INTO <% env %>_tasty_bytes.raw_pos.country
-- (
--    country_id,
--    country,
--    iso_currency,
--    iso_country,
--    city_id,
--    city,
--    city_population
-- )
-- FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/country/;


-- franchise table load
COPY INTO <% env %>_tasty_bytes.raw_pos.franchise
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/franchise/;


-- location table load
COPY INTO <% env %>_tasty_bytes.raw_pos.location
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/location/;


-- menu table load
COPY INTO <% env %>_tasty_bytes.raw_pos.menu
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/menu/;


-- truck table load
COPY INTO <% env %>_tasty_bytes.raw_pos.truck
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/truck/;


-- customer_loyalty table load
COPY INTO <% env %>_tasty_bytes.raw_customer.customer_loyalty
FROM @<% env %>_tasty_bytes.public.s3load/raw_customer/customer_loyalty/;


-- order_header table load
COPY INTO <% env %>_tasty_bytes.raw_pos.order_header
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/subset_order_header/;


-- order_detail table load
COPY INTO <% env %>_tasty_bytes.raw_pos.order_detail
FROM @<% env %>_tasty_bytes.public.s3load/raw_pos/subset_order_detail/;
