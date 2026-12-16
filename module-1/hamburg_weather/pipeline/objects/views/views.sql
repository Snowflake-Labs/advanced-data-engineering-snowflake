-- Create view that adds weather data for cities where Tasty Bytes operates
CREATE OR REPLACE VIEW {{env}}_tasty_bytes.harmonized.daily_weather_v
COMMENT = 'Weather Source Daily History filtered to Tasty Bytes supported Cities'
    AS
SELECT
    hd.*,
    TO_VARCHAR(hd.date_valid_std, 'YYYY-MM') AS yyyy_mm,
    pc.city_name AS city,
    c.country AS country_desc
FROM THE_WEATHER_NETWORK_FOR_BUSINESS_FROSTBYTE.onpoint_id.history_day hd
JOIN THE_WEATHER_NETWORK_FOR_BUSINESS_FROSTBYTE.onpoint_id.postal_codes pc
    ON pc.postal_code = hd.postal_code
    AND pc.country = hd.country
JOIN {{env}}_tasty_bytes.raw_pos.country c
    ON c.iso_country = hd.country
    AND c.city = hd.city_name;

-- Aggregate each source first so multiple postal codes cannot multiply sales.
CREATE OR REPLACE VIEW {{env}}_tasty_bytes.analytics.daily_city_metrics_v
COMMENT = 'Daily weather and sales by city and country'
AS
WITH daily_weather AS (
    SELECT
        date_valid_std AS date,
        city_name,
        country_desc,
        ROUND(AVG(avg_temperature_air_2m_f), 2) AS avg_temperature_fahrenheit,
        ROUND(AVG({{env}}_tasty_bytes.analytics.fahrenheit_to_celsius(avg_temperature_air_2m_f)), 2) AS avg_temperature_celsius,
        ROUND(AVG(tot_precipitation_in), 2) AS avg_precipitation_inches,
        ROUND(AVG({{env}}_tasty_bytes.analytics.inch_to_millimeter(tot_precipitation_in)), 2) AS avg_precipitation_millimeters,
        MAX(max_wind_speed_100m_mph) AS max_wind_speed_100m_mph
    FROM {{env}}_tasty_bytes.harmonized.daily_weather_v
    GROUP BY date_valid_std, city_name, country_desc
),
daily_orders AS (
    SELECT
        DATE(order_ts) AS order_date,
        primary_city,
        country,
        SUM(price) AS daily_sales
    FROM {{env}}_tasty_bytes.harmonized.orders_v
    GROUP BY DATE(order_ts), primary_city, country
)
SELECT
    w.date,
    w.city_name,
    w.country_desc,
    COALESCE(o.daily_sales, 0) AS daily_sales,
    w.avg_temperature_fahrenheit,
    w.avg_temperature_celsius,
    w.avg_precipitation_inches,
    w.avg_precipitation_millimeters,
    w.max_wind_speed_100m_mph
FROM daily_weather w
LEFT JOIN daily_orders o
    ON w.date = o.order_date
    AND w.city_name = o.primary_city
    AND w.country_desc = o.country;

-- Keep the course dashboard scoped to February 2022.
CREATE OR REPLACE VIEW {{env}}_tasty_bytes.harmonized.weather_hamburg
AS
SELECT *
FROM {{env}}_tasty_bytes.analytics.daily_city_metrics_v
WHERE country_desc = 'Germany'
    AND city_name = 'Hamburg'
    AND date >= DATE '2022-02-01'
    AND date < DATE '2022-03-01'
ORDER BY date;

CREATE OR REPLACE VIEW {{env}}_tasty_bytes.harmonized.windspeed_hamburg
AS
SELECT
    country_desc,
    city_name,
    date_valid_std,
    MAX(max_wind_speed_100m_mph) AS max_wind_speed_100m_mph
FROM {{env}}_tasty_bytes.harmonized.daily_weather_v
WHERE country_desc = 'Germany'
    AND city_name = 'Hamburg'
GROUP BY country_desc, city_name, date_valid_std
ORDER BY date_valid_std DESC;
