CREATE DATABASE retail_analytics;
USE retail_analytics;

CREATE TABLE inventory_daily (
    record_id VARCHAR(20) PRIMARY KEY,
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    channel_id VARCHAR(10),
    channel VARCHAR(100),
    sku VARCHAR(30),
    colour_variant VARCHAR(50),
    opening_inventory INT,
    replenishment_units INT,
    order_placed_units INT,
    closing_inventory INT,
    stockout_hours DECIMAL(10,2),
    inventory_cover_days DECIMAL(10,2),
    supplier_lead_time_days DECIMAL(10,2)
);

CREATE TABLE market_events (
    event_id VARCHAR(20) PRIMARY KEY,
    event_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    scope VARCHAR(100),
    event_type VARCHAR(100),
    description TEXT
);

CREATE TABLE marketing_daily (
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    channel_id VARCHAR(10),
    channel VARCHAR(100),
    campaign_type VARCHAR(100),
    ad_spend DECIMAL(12,2),
    impressions INT,
    clicks INT,
    product_page_views INT,
    add_to_cart_count INT,

    PRIMARY KEY (date, city_id, channel_id)
);

CREATE TABLE model_ready_daily (
    record_id VARCHAR(20) PRIMARY KEY,
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    channel_id VARCHAR(10),
    channel VARCHAR(100),
    sku VARCHAR(30),
    colour_variant VARCHAR(50),

    year INT,
    month INT,
    day_of_week VARCHAR(15),
    days_since_launch INT,

    is_weekend BOOLEAN,
    is_payday_window BOOLEAN,
    is_public_holiday BOOLEAN,
    festival_name VARCHAR(100),

    maximum_temperature_c DECIMAL(10,2),
    rainfall_mm DECIMAL(10,2),
    humidity_pct DECIMAL(10,2),
    air_quality_index DECIMAL(10,2),
    heatwave_flag BOOLEAN,

    list_price DECIMAL(12,2),
    discount_pct DECIMAL(10,4),
    selling_price DECIMAL(12,2),
    competitor_median_price DECIMAL(12,2),
    price_gap_pct DECIMAL(10,4),
    unit_cost DECIMAL(12,2),

    campaign_type VARCHAR(100),
    allocated_ad_spend DECIMAL(12,2),
    impressions INT,
    clicks INT,
    product_page_views INT,
    add_to_cart_count INT,

    opening_inventory INT,
    replenishment_units INT,
    order_placed_units INT,
    closing_inventory INT,
    stockout_hours DECIMAL(10,2),
    inventory_cover_days DECIMAL(10,2),
    supplier_lead_time_days DECIMAL(10,2),

    potential_demand INT,
    units_ordered INT,
    cancellation_units INT,
    units_sold INT,
    lost_sales_units INT,

    conversion_rate DECIMAL(10,4),
    gross_revenue DECIMAL(14,2),
    return_value DECIMAL(14,2),
    net_revenue DECIMAL(14,2),
    gross_margin DECIMAL(14,2),

    average_delivery_days DECIMAL(10,2),
    return_units INT,
    return_rate DECIMAL(10,4),
    new_review_count INT,
    average_rating DECIMAL(4,2),
    negative_review_share DECIMAL(10,4),

    primary_return_reason VARCHAR(150),
    event_name VARCHAR(200)
);

CREATE TABLE returns_reviews (
    record_id VARCHAR(20) PRIMARY KEY,
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    channel_id VARCHAR(10),
    channel VARCHAR(100),
    sku VARCHAR(30),
    colour_variant VARCHAR(50),
    return_units INT,
    return_rate DECIMAL(10,4),
    return_value DECIMAL(14,2),
    primary_return_reason VARCHAR(150),
    new_review_count INT,
    average_rating DECIMAL(4,2),
    negative_review_share DECIMAL(10,4),
    average_delivery_days DECIMAL(10,2)
);

CREATE TABLE sales_daily (
    record_id VARCHAR(20) PRIMARY KEY,
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    channel_id VARCHAR(10),
    channel VARCHAR(100),
    sku VARCHAR(30),
    colour_variant VARCHAR(50),

    year INT,
    month INT,
    day_of_week VARCHAR(15),
    days_since_launch INT,

    is_weekend BOOLEAN,
    is_payday_window BOOLEAN,
    is_public_holiday BOOLEAN,
    festival_name VARCHAR(100),

    list_price DECIMAL(12,2),
    discount_pct DECIMAL(10,4),
    selling_price DECIMAL(12,2),
    competitor_median_price DECIMAL(12,2),
    price_gap_pct DECIMAL(10,4),
    unit_cost DECIMAL(12,2),

    campaign_type VARCHAR(100),
    allocated_ad_spend DECIMAL(12,2),
    impressions INT,
    clicks INT,
    product_page_views INT,
    add_to_cart_count INT,

    potential_demand INT,
    units_ordered INT,
    cancellation_units INT,
    units_sold INT,
    lost_sales_units INT,

    conversion_rate DECIMAL(10,4),
    gross_revenue DECIMAL(14,2),
    return_value DECIMAL(14,2),
    net_revenue DECIMAL(14,2),
    gross_margin DECIMAL(14,2),

    average_delivery_days DECIMAL(10,2),
    return_units INT,
    return_rate DECIMAL(10,4),
    new_review_count INT,
    average_rating DECIMAL(4,2),
    negative_review_share DECIMAL(10,4),

    primary_return_reason VARCHAR(150),
    event_name VARCHAR(200)
);

CREATE TABLE weather_calendar (
    date DATE,
    city_id VARCHAR(10),
    city VARCHAR(100),
    maximum_temperature_c DECIMAL(10,2),
    rainfall_mm DECIMAL(10,2),
    humidity_pct DECIMAL(10,2),
    air_quality_index DECIMAL(10,2),
    heatwave_flag BOOLEAN,
    is_public_holiday BOOLEAN,
    festival_name VARCHAR(100),

    PRIMARY KEY (date, city_id)
);

SHOW TABLES;

LOAD DATA LOCAL INFILE "C:/Users/shaik/Downloads/archive (1)/inventory_daily.csv"
INTO TABLE inventory_daily
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(record_id, date, city_id, city, channel_id, channel, sku,
 colour_variant, opening_inventory, replenishment_units,
 order_placed_units, closing_inventory, stockout_hours,
 inventory_cover_days, supplier_lead_time_days);
 select * from inventory_daily;
 #2
LOAD DATA LOCAL INFILE
'C:/Users/shaik/Downloads/archive (1)/market_events.csv'
INTO TABLE market_events
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    event_id,
    event_name,
    start_date,
    end_date,
    scope,
    event_type,
    description
);
SELECT * FROM market_events;
 
 #3
 select * from marketing_daily;
 LOAD DATA LOCAL INFILE "C:/Users/shaik/Downloads/archive (1)/marketing_daily.csv"
INTO TABLE marketing_daily
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(date, city_id, city, channel_id, channel, campaign_type,
 ad_spend, impressions, clicks, product_page_views,
 add_to_cart_count);
 SELECT * FROM  marketing_daily;
 #4
 select * from model_ready_daily;
 LOAD DATA LOCAL INFILE "C:/Users/shaik/Downloads/archive (1)/model_ready_daily.csv"
INTO TABLE model_ready_daily
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(record_id, date, city_id, city, channel_id, channel,
 sku, colour_variant, year, month, day_of_week,
 days_since_launch, is_weekend, is_payday_window,
 is_public_holiday, festival_name, maximum_temperature_c,
 rainfall_mm, humidity_pct, air_quality_index, heatwave_flag,
 list_price, discount_pct, selling_price, competitor_median_price,
 price_gap_pct, unit_cost, campaign_type, allocated_ad_spend,
 impressions, clicks, product_page_views, add_to_cart_count,
 opening_inventory, replenishment_units, order_placed_units,
 closing_inventory, stockout_hours, inventory_cover_days,
 supplier_lead_time_days, potential_demand, units_ordered,
 cancellation_units, units_sold, lost_sales_units, conversion_rate,
 gross_revenue, return_value, net_revenue, gross_margin,
 average_delivery_days, return_units, return_rate,
 new_review_count, average_rating, negative_review_share,
 primary_return_reason, event_name);
 
 SELECT * FROM model_ready_daily
 
 #5
 select * from returns_reviews;
 LOAD DATA LOCAL INFILE 'C:/Users/shaik/Downloads/archive (1)/returns_reviews.csv'
INTO TABLE returns_reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(record_id, date, city_id, city, channel_id, channel,
 sku, colour_variant, return_units, return_rate,
 return_value, primary_return_reason, new_review_count,
 average_rating, negative_review_share, average_delivery_days);
 SELECT * FROM returns_reviews;
 
 #6
 LOAD DATA LOCAL INFILE "C:/Users/shaik/Downloads/archive (1)/sales_daily.csv"
INTO TABLE sales_daily
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(record_id, date, city_id, city, channel_id, channel,
 sku, colour_variant, year, month, day_of_week,
 days_since_launch, is_weekend, is_payday_window,
 is_public_holiday, festival_name, list_price, discount_pct,
 selling_price, competitor_median_price, price_gap_pct,
 unit_cost, campaign_type, allocated_ad_spend, impressions,
 clicks, product_page_views, add_to_cart_count, potential_demand,
 units_ordered, cancellation_units, units_sold, lost_sales_units,
 conversion_rate, gross_revenue, return_value, net_revenue,
 gross_margin, average_delivery_days, return_units, return_rate,
 new_review_count, average_rating, negative_review_share,
 primary_return_reason, event_name);
 select * from sales_daily;
 #7
 LOAD DATA LOCAL INFILE "C:/Users/shaik/Downloads/archive (1)/weather_calendar.csv"
INTO TABLE weather_calendar
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(date, city_id, city, maximum_temperature_c, rainfall_mm,
 humidity_pct, air_quality_index, heatwave_flag,
 is_public_holiday, festival_name);
    
SELECT * FROM weather_calendar;


CREATE TABLE dim_date (
    date_id DATE PRIMARY KEY
);

CREATE TABLE dim_city (
    city_id VARCHAR(10) PRIMARY KEY,
    city VARCHAR(100)
);

CREATE TABLE dim_channel (
    channel_id VARCHAR(10) PRIMARY KEY,
    channel VARCHAR(100)
);

CREATE TABLE dim_product (
    sku VARCHAR(30),
    colour_variant VARCHAR(50),
    PRIMARY KEY (sku, colour_variant)
);


-- DATE DIMENSION
INSERT IGNORE INTO dim_date (date_id)
SELECT `date` FROM sales_daily WHERE `date` IS NOT NULL
UNION
SELECT `date` FROM inventory_daily WHERE `date` IS NOT NULL
UNION
SELECT `date` FROM marketing_daily WHERE `date` IS NOT NULL
UNION
SELECT `date` FROM returns_reviews WHERE `date` IS NOT NULL
UNION
SELECT `date` FROM weather_calendar WHERE `date` IS NOT NULL
UNION
SELECT `date` FROM model_ready_daily WHERE `date` IS NOT NULL;


-- CITY DIMENSION
INSERT INTO dim_city (city_id, city)
SELECT city_id, MAX(city)
FROM (
    SELECT city_id, city FROM sales_daily
    UNION ALL
    SELECT city_id, city FROM inventory_daily
    UNION ALL
    SELECT city_id, city FROM marketing_daily
    UNION ALL
    SELECT city_id, city FROM returns_reviews
    UNION ALL
    SELECT city_id, city FROM weather_calendar
    UNION ALL
    SELECT city_id, city FROM model_ready_daily
) AS cities
WHERE city_id IS NOT NULL
GROUP BY city_id;


-- CHANNEL DIMENSION
INSERT INTO dim_channel (channel_id, channel)
SELECT channel_id, MAX(channel)
FROM (
    SELECT channel_id, channel FROM sales_daily
    UNION ALL
    SELECT channel_id, channel FROM inventory_daily
    UNION ALL
    SELECT channel_id, channel FROM marketing_daily
    UNION ALL
    SELECT channel_id, channel FROM returns_reviews
    UNION ALL
    SELECT channel_id, channel FROM model_ready_daily
) AS channels
WHERE channel_id IS NOT NULL
GROUP BY channel_id;


-- PRODUCT DIMENSION
INSERT INTO dim_product (sku, colour_variant)
SELECT DISTINCT sku, colour_variant
FROM (
    SELECT sku, colour_variant FROM sales_daily
    UNION
    SELECT sku, colour_variant FROM inventory_daily
    UNION
    SELECT sku, colour_variant FROM returns_reviews
    UNION
    SELECT sku, colour_variant FROM model_ready_daily
) AS products
WHERE sku IS NOT NULL
  AND colour_variant IS NOT NULL;
  
  
  ALTER TABLE sales_daily
ADD CONSTRAINT fk_sales_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_sales_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id),

ADD CONSTRAINT fk_sales_channel
FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),

ADD CONSTRAINT fk_sales_product
FOREIGN KEY (sku, colour_variant)
REFERENCES dim_product(sku, colour_variant);


ALTER TABLE inventory_daily
ADD CONSTRAINT fk_inventory_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_inventory_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id),

ADD CONSTRAINT fk_inventory_channel
FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),

ADD CONSTRAINT fk_inventory_product
FOREIGN KEY (sku, colour_variant)
REFERENCES dim_product(sku, colour_variant);


ALTER TABLE marketing_daily
ADD CONSTRAINT fk_marketing_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_marketing_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id),

ADD CONSTRAINT fk_marketing_channel
FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id);



ALTER TABLE returns_reviews
ADD CONSTRAINT fk_returns_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_returns_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id),

ADD CONSTRAINT fk_returns_channel
FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),

ADD CONSTRAINT fk_returns_product
FOREIGN KEY (sku, colour_variant)
REFERENCES dim_product(sku, colour_variant);

ALTER TABLE weather_calendar
ADD CONSTRAINT fk_weather_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_weather_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id);



ALTER TABLE weather_calendar
ADD CONSTRAINT fk_weather_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_weather_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id);




ALTER TABLE model_ready_daily
ADD CONSTRAINT fk_model_date
FOREIGN KEY (`date`) REFERENCES dim_date(date_id),

ADD CONSTRAINT fk_model_city
FOREIGN KEY (city_id) REFERENCES dim_city(city_id),

ADD CONSTRAINT fk_model_channel
FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),

ADD CONSTRAINT fk_model_product
FOREIGN KEY (sku, colour_variant)
REFERENCES dim_product(sku, colour_variant);


CREATE TABLE event_sales_mapping (
    event_id VARCHAR(20),
    sales_record_id VARCHAR(20),

    PRIMARY KEY (event_id, sales_record_id),

    FOREIGN KEY (event_id)
        REFERENCES market_events(event_id),

    FOREIGN KEY (sales_record_id)
        REFERENCES sales_daily(record_id)
);


INSERT IGNORE INTO event_sales_mapping (event_id, sales_record_id)
SELECT
    e.event_id,
    s.record_id
FROM market_events e
JOIN sales_daily s
    ON e.event_name = s.event_name
   AND s.`date` BETWEEN e.start_date AND e.end_date;
   
# ------ Sales Analysis
#1 Find the total revenue, net revenue, and total units sold for each city. Display cities in descending order of net revenue.
# Basic query
SELECT
    city,
    SUM(gross_revenue) AS total_revenue,
    SUM(net_revenue) AS total_net_revenue,
    SUM(units_sold) AS total_units_sold
FROM sales_daily
GROUP BY city
ORDER BY total_net_revenue DESC;
# Using a subquery
SELECT *
FROM (
    SELECT
        city,
        SUM(gross_revenue) AS total_revenue,
        SUM(net_revenue) AS total_net_revenue,
        SUM(units_sold) AS total_units_sold
    FROM sales_daily
    GROUP BY city
) AS city_sales
ORDER BY total_net_revenue DESC;
# Using a VIEW
CREATE OR REPLACE VIEW vw_city_sales AS
SELECT
    city,
    SUM(gross_revenue) AS total_revenue,
    SUM(net_revenue) AS total_net_revenue,
    SUM(units_sold) AS total_units_sold
FROM sales_daily
GROUP BY city;
SELECT *
FROM vw_city_sales
ORDER BY total_net_revenue DESC;
# Using a CTE
WITH city_performance AS (
    SELECT
        city,
        SUM(gross_revenue) AS total_revenue,
        SUM(net_revenue) AS total_net_revenue,
        SUM(units_sold) AS total_units_sold
    FROM sales_daily
    GROUP BY city
)
SELECT
    city,
    total_revenue,
    total_net_revenue,
    total_units_sold
FROM city_performance
ORDER BY total_net_revenue DESC;

# Q2. Identify the top 10 products (SKU and colour variant) based on total units sold and calculate their total revenue and average selling price.
# 1. Basic query
SELECT
    sku,
    colour_variant,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_revenue,
    AVG(selling_price) AS avg_selling_price
FROM sales_daily
GROUP BY sku, colour_variant
ORDER BY total_units_sold DESC
LIMIT 10;
#2. Using a subquery
SELECT *
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_revenue,
        AVG(selling_price) AS avg_selling_price
    FROM sales_daily
    GROUP BY sku, colour_variant
) AS product_sales
ORDER BY total_units_sold DESC
LIMIT 10;
#Using SQL clauses and HAVING
SELECT
    sku,
    colour_variant,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_revenue,
    AVG(selling_price) AS avg_selling_price
FROM sales_daily
WHERE units_sold IS NOT NULL
GROUP BY sku, colour_variant
HAVING SUM(units_sold) > 100
ORDER BY total_units_sold DESC
LIMIT 10;
# Using a CTE
WITH product_performance AS (
    SELECT
        sku,
        colour_variant,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_revenue,
        AVG(selling_price) AS avg_selling_price
    FROM sales_daily
    GROUP BY sku, colour_variant
),
ranked_products AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_units_sold DESC
        ) AS product_rank
    FROM product_performance
)
SELECT
    sku,
    colour_variant,
    total_units_sold,
    total_revenue,
    avg_selling_price,
    product_rank
FROM ranked_products
WHERE product_rank <= 10
ORDER BY product_rank;

# Q3. Analyze monthly sales performance by calculating total units sold, total gross revenue, total net revenue, and average selling price for each month.
#  Identify the months with the highest net revenue.
# Basic query
SELECT
    year,
    month,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(net_revenue) AS total_net_revenue,
    AVG(selling_price) AS avg_selling_price
FROM sales_daily
GROUP BY year, month
ORDER BY total_net_revenue DESC;
select distinct(month) as mn from sales_daily;
# Using a VIEW
CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    year,
    month,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(net_revenue) AS total_net_revenue,
    AVG(selling_price) AS avg_selling_price
FROM sales_daily
GROUP BY year, month;
SELECT *
FROM vw_monthly_sales
ORDER BY total_net_revenue DESC;
# Using SQL clauses and HAVING
SELECT
    year,
    month,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(net_revenue) AS total_net_revenue,
    AVG(selling_price) AS avg_selling_price
FROM sales_daily
WHERE net_revenue IS NOT NULL
GROUP BY year, month
HAVING SUM(net_revenue) > 100000
ORDER BY total_net_revenue DESC
LIMIT 10;
#Using a CTE and DENSE_RANK()
WITH monthly_performance AS (
    SELECT
        year,
        month,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_gross_revenue,
        SUM(net_revenue) AS total_net_revenue,
        AVG(selling_price) AS avg_selling_price
    FROM sales_daily
    GROUP BY year, month
),
ranked_months AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_net_revenue DESC
        ) AS revenue_rank
    FROM monthly_performance
)
SELECT
    year,
    month,
    total_units_sold,
    total_gross_revenue,
    total_net_revenue,
    avg_selling_price,
    revenue_rank
FROM ranked_months
ORDER BY revenue_rank;

# 2 Marketing Analysis
# Q4. Identify the top-performing marketing campaigns based on total advertising spend, impressions, clicks, product page views, and add-to-cart count.
# Basic query
SELECT
    campaign_type,
    SUM(ad_spend) AS total_ad_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(product_page_views) AS total_page_views,
    SUM(add_to_cart_count) AS total_add_to_cart
FROM marketing_daily
GROUP BY campaign_type
ORDER BY total_add_to_cart DESC;
# Using a subquery
SELECT *
FROM (
    SELECT
        campaign_type,
        SUM(ad_spend) AS total_ad_spend,
        SUM(impressions) AS total_impressions,
        SUM(clicks) AS total_clicks,
        SUM(product_page_views) AS total_page_views,
        SUM(add_to_cart_count) AS total_add_to_cart
    FROM marketing_daily
    GROUP BY campaign_type
) AS campaign_performance
ORDER BY total_add_to_cart DESC;
# Using SQL clauses and HAVING
SELECT
    campaign_type,
    SUM(ad_spend) AS total_ad_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(product_page_views) AS total_page_views,
    SUM(add_to_cart_count) AS total_add_to_cart
FROM marketing_daily
WHERE campaign_type IS NOT NULL
GROUP BY campaign_type
HAVING SUM(clicks) > 1000
ORDER BY total_clicks DESC;
#Using a CTE and DENSE_RANK()
WITH campaign_summary AS (
    SELECT
        campaign_type,
        SUM(ad_spend) AS total_ad_spend,
        SUM(impressions) AS total_impressions,
        SUM(clicks) AS total_clicks,
        SUM(product_page_views) AS total_page_views,
        SUM(add_to_cart_count) AS total_add_to_cart
    FROM marketing_daily
    GROUP BY campaign_type
),
ranked_campaigns AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_add_to_cart DESC
        ) AS campaign_rank
    FROM campaign_summary
)
SELECT
    campaign_type,
    total_ad_spend,
    total_impressions,
    total_clicks,
    total_page_views,
    total_add_to_cart,
    campaign_rank
FROM ranked_campaigns
ORDER BY campaign_rank;

#Q5. Compare marketing channels based on advertising spend, total clicks, and cost per click (CPC) to identify the most cost-efficient channel.
#Basic query
SELECT
    channel,
    SUM(ad_spend) AS total_ad_spend,
    SUM(clicks) AS total_clicks,
    ROUND(SUM(ad_spend) / NULLIF(SUM(clicks), 0), 2) AS cost_per_click
FROM marketing_daily
GROUP BY channel
ORDER BY cost_per_click ASC;
# Using a subquery
SELECT
    channel,
    total_ad_spend,
    total_clicks,
    ROUND(total_ad_spend / NULLIF(total_clicks, 0), 2) AS cost_per_click
FROM (
    SELECT
        channel,
        SUM(ad_spend) AS total_ad_spend,
        SUM(clicks) AS total_clicks
    FROM marketing_daily
    GROUP BY channel
) AS channel_summary
ORDER BY cost_per_click ASC;
# Using a VIEW
CREATE OR REPLACE VIEW vw_channel_marketing AS
SELECT
    channel,
    SUM(ad_spend) AS total_ad_spend,
    SUM(clicks) AS total_clicks
FROM marketing_daily
GROUP BY channel;
SELECT
    channel,
    total_ad_spend,
    total_clicks,
    ROUND(total_ad_spend / NULLIF(total_clicks, 0), 2) AS cost_per_click
FROM vw_channel_marketing
ORDER BY cost_per_click ASC;
# Using SQL clauses and HAVING
SELECT
    channel,
    SUM(ad_spend) AS total_ad_spend,
    SUM(clicks) AS total_clicks,
    ROUND(SUM(ad_spend) / NULLIF(SUM(clicks), 0), 2) AS cost_per_click
FROM marketing_daily
WHERE channel IS NOT NULL
GROUP BY channel
HAVING SUM(clicks) > 100
ORDER BY cost_per_click ASC
LIMIT 10;

# 6 Analyze the relationship between marketing expenditure and sales revenue across different channels. 
# Identify which channel generates the highest revenue compared with its advertising spend.
# Basic query
SELECT
    channel,
    SUM(allocated_ad_spend) AS total_ad_spend,
    SUM(gross_revenue) AS total_revenue,
    ROUND(
        SUM(gross_revenue) /
        NULLIF(SUM(allocated_ad_spend), 0), 2
    ) AS revenue_to_ad_spend_ratio
FROM sales_daily
GROUP BY channel
ORDER BY revenue_to_ad_spend_ratio DESC;
# Using a subquery and INNER JOIN
SELECT
    m.channel,
    m.total_ad_spend,
    s.total_revenue,
    ROUND(
        s.total_revenue /
        NULLIF(m.total_ad_spend, 0), 2
    ) AS revenue_to_ad_spend_ratio
FROM (
    SELECT
        channel_id,
        channel,
        SUM(ad_spend) AS total_ad_spend
    FROM marketing_daily
    GROUP BY channel_id, channel
) AS m
INNER JOIN (
    SELECT
        channel_id,
        SUM(gross_revenue) AS total_revenue
    FROM sales_daily
    GROUP BY channel_id
) AS s
    ON m.channel_id = s.channel_id
ORDER BY revenue_to_ad_spend_ratio DESC;
# Using a VIEW and INNER JOIN
CREATE OR REPLACE VIEW vw_marketing_channel_spend AS
SELECT
    channel_id,
    channel,
    SUM(ad_spend) AS total_ad_spend
FROM marketing_daily
GROUP BY channel_id, channel;

CREATE OR REPLACE VIEW vw_sales_channel_revenue AS
SELECT
    channel_id,
    channel,
    SUM(gross_revenue) AS total_revenue
FROM sales_daily
GROUP BY channel_id, channel;

SELECT
    m.channel,
    m.total_ad_spend,
    s.total_revenue,
    ROUND(
        s.total_revenue /
        NULLIF(m.total_ad_spend, 0), 2
    ) AS revenue_to_ad_spend_ratio
FROM vw_marketing_channel_spend m
INNER JOIN vw_sales_channel_revenue s
    ON m.channel_id = s.channel_id
ORDER BY revenue_to_ad_spend_ratio DESC;
# Using LEFT JOIN, GROUP BY and HAVING
SELECT
    m.channel_id,
    m.channel,
    SUM(m.ad_spend) AS total_ad_spend,
    COALESCE(SUM(s.gross_revenue), 0) AS total_revenue,
    ROUND(
        COALESCE(SUM(s.gross_revenue), 0) /
        NULLIF(SUM(m.ad_spend), 0), 2
    ) AS revenue_to_ad_spend_ratio
FROM marketing_daily m
LEFT JOIN (
    SELECT
        `date`,
        city_id,
        channel_id,
        SUM(gross_revenue) AS gross_revenue
    FROM sales_daily
    GROUP BY `date`, city_id, channel_id
) s
    ON m.`date` = s.`date`
   AND m.city_id = s.city_id
   AND m.channel_id = s.channel_id
GROUP BY m.channel_id, m.channel
HAVING SUM(m.ad_spend) > 0
   AND COALESCE(SUM(s.gross_revenue), 0) > 0
ORDER BY revenue_to_ad_spend_ratio DESC;

# 3 Inventory Analysis
# Q7. Identify products with low closing inventory and high stockout hours. Rank products to identify which ones need inventory attention.
# Basic query
SELECT
    sku,
    colour_variant,
    SUM(closing_inventory) AS total_closing_inventory,
    ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
    SUM(stockout_hours) AS total_stockout_hours,
    SUM(replenishment_units) AS total_replenishment
FROM inventory_daily
GROUP BY sku, colour_variant
ORDER BY total_closing_inventory ASC,
         total_stockout_hours DESC;
# Subquery
SELECT *
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(closing_inventory) AS total_closing_inventory,
        ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
        SUM(stockout_hours) AS total_stockout_hours,
        SUM(replenishment_units) AS total_replenishment
    FROM inventory_daily
    GROUP BY sku, colour_variant
) AS product_inventory
ORDER BY total_closing_inventory ASC,
         total_stockout_hours DESC;
# Create a VIEW
CREATE VIEW vw_product_inventory AS
SELECT
    sku,
    colour_variant,
    SUM(closing_inventory) AS total_closing_inventory,
    ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
    SUM(stockout_hours) AS total_stockout_hours,
    SUM(replenishment_units) AS total_replenishment
FROM inventory_daily
GROUP BY sku, colour_variant;
SELECT *
FROM vw_product_inventory
ORDER BY total_closing_inventory ASC,
         total_stockout_hours DESC;
# Using CTE and DENSE_RANK()
WITH product_inventory AS (
    SELECT
        sku,
        colour_variant,
        SUM(closing_inventory) AS total_closing_inventory,
        ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
        SUM(stockout_hours) AS total_stockout_hours,
        SUM(replenishment_units) AS total_replenishment
    FROM inventory_daily
    GROUP BY sku, colour_variant
),
ranked_inventory AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_closing_inventory ASC
        ) AS inventory_rank
    FROM product_inventory
)
SELECT *
FROM ranked_inventory
ORDER BY inventory_rank,
         total_stockout_hours DESC;

# 8 Identify products that have high sales demand but low available inventory. Find products that may face stock shortages.
# Basic query
SELECT
    sku,
    colour_variant,
    SUM(closing_inventory) AS total_closing_inventory,
    SUM(order_placed_units) AS total_order_placed,
    ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
    SUM(stockout_hours) AS total_stockout_hours
FROM inventory_daily
GROUP BY sku, colour_variant
ORDER BY total_closing_inventory ASC,
         total_stockout_hours DESC
LIMIT 10;
# Using a subquery
SELECT *
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(closing_inventory) AS total_closing_inventory,
        SUM(order_placed_units) AS total_order_placed,
        ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days
    FROM inventory_daily
    GROUP BY sku, colour_variant
) AS product_inventory
WHERE total_closing_inventory < (
    SELECT AVG(product_total)
    FROM (
        SELECT
            SUM(closing_inventory) AS product_total
        FROM inventory_daily
        GROUP BY sku, colour_variant
    ) AS inventory_average
)
ORDER BY total_closing_inventory ASC;
# Using a VIEW
CREATE VIEW vw_inventory_summary AS
SELECT
    sku,
    colour_variant,
    SUM(closing_inventory) AS total_closing_inventory,
    SUM(order_placed_units) AS total_order_placed,
    ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days,
    SUM(stockout_hours) AS total_stockout_hours
FROM inventory_daily
GROUP BY sku, colour_variant;
SELECT *
FROM vw_inventory_summary
ORDER BY total_closing_inventory ASC
LIMIT 10;
# 9 Analyse inventory replenishment and supplier performance. Identify products with high supplier lead times, frequent stockouts, and insufficient replenishment.
# Basic query
SELECT
    sku,
    colour_variant,
    SUM(replenishment_units) AS total_replenishment,
    SUM(order_placed_units) AS total_order_placed,
    ROUND(AVG(supplier_lead_time_days), 2) AS avg_supplier_lead_time,
    SUM(stockout_hours) AS total_stockout_hours,
    ROUND(AVG(inventory_cover_days), 2) AS avg_inventory_cover_days
FROM inventory_daily
GROUP BY sku, colour_variant
ORDER BY avg_supplier_lead_time DESC,
         total_stockout_hours DESC;
# Using a subquery
SELECT *
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(replenishment_units) AS total_replenishment,
        SUM(order_placed_units) AS total_order_placed,
        AVG(supplier_lead_time_days) AS avg_supplier_lead_time,
        SUM(stockout_hours) AS total_stockout_hours
    FROM inventory_daily
    GROUP BY sku, colour_variant
) AS supplier_performance
WHERE avg_supplier_lead_time > (
    SELECT AVG(product_lead_time)
    FROM (
        SELECT
            AVG(supplier_lead_time_days) AS product_lead_time
        FROM inventory_daily
        GROUP BY sku, colour_variant
    ) AS average_lead_time
)
ORDER BY avg_supplier_lead_time DESC;
# INNER JOIN with GROUP BY
SELECT
    i.sku,
    i.colour_variant,
    ROUND(AVG(i.supplier_lead_time_days), 2) AS avg_supplier_lead_time,
    SUM(i.replenishment_units) AS total_replenishment,
    SUM(i.closing_inventory) AS total_closing_inventory,
    SUM(i.stockout_hours) AS total_stockout_hours,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.lost_sales_units) AS total_lost_sales
FROM inventory_daily i
INNER JOIN sales_daily s
    ON i.sku = s.sku
   AND i.colour_variant = s.colour_variant
   AND i.`date` = s.`date`
   AND i.city_id = s.city_id
   AND i.channel_id = s.channel_id
GROUP BY i.sku, i.colour_variant
ORDER BY avg_supplier_lead_time DESC,
         total_stockout_hours DESC;
         
# 4: Returns & Reviews Analysis
# 10. Identify products with the highest return rates and analyse their return value, customer ratings, and negative review share.
# Basic SQL query
SELECT
    sku,
    colour_variant,
    SUM(return_units) AS total_return_units,
    ROUND(AVG(return_rate) * 100, 2) AS avg_return_percentage,
    SUM(return_value) AS total_return_value,
    ROUND(AVG(average_rating), 2) AS avg_customer_rating,
    ROUND(AVG(negative_review_share) * 100, 2) AS negative_review_percentage
FROM returns_reviews
GROUP BY sku, colour_variant
ORDER BY avg_return_percentage DESC;
#Using a subquery
SELECT *
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(return_units) AS total_return_units,
        AVG(return_rate) AS avg_return_rate,
        SUM(return_value) AS total_return_value,
        AVG(average_rating) AS avg_customer_rating,
        AVG(negative_review_share) AS negative_review_share
    FROM returns_reviews
    GROUP BY sku, colour_variant
) AS product_returns
ORDER BY avg_return_rate DESC;
#Using WHERE, GROUP BY, HAVING and LIMIT
SELECT
    sku,
    colour_variant,
    SUM(return_units) AS total_return_units,
    ROUND(AVG(return_rate) * 100, 2) AS return_percentage,
    SUM(return_value) AS total_return_value,
    ROUND(AVG(average_rating), 2) AS avg_customer_rating,
    ROUND(AVG(negative_review_share) * 100, 2) AS negative_review_percentage
FROM returns_reviews
WHERE return_rate IS NOT NULL
GROUP BY sku, colour_variant
HAVING AVG(return_rate) > 0.10
   AND AVG(average_rating) < 3.5
   AND AVG(negative_review_share) > 0.20
ORDER BY return_percentage DESC
LIMIT 10;

# 11 Identify the most common product return reasons and analyse their impact on revenue.
# Basic SQL query
SELECT
    primary_return_reason,
    SUM(return_units) AS total_return_units,
    SUM(return_value) AS total_return_value,
    AVG(return_rate) * 100 AS average_return_rate,
    AVG(average_rating) AS average_customer_rating
FROM returns_reviews
WHERE primary_return_reason IS NOT NULL
GROUP BY primary_return_reason
ORDER BY total_return_units DESC;
# Subquery
SELECT *
FROM (
    SELECT
        primary_return_reason,
        SUM(return_units) AS total_return_units,
        SUM(return_value) AS total_return_value,
        AVG(return_rate) * 100 AS average_return_rate,
        AVG(average_rating) AS average_customer_rating
    FROM returns_reviews
    WHERE primary_return_reason IS NOT NULL
    GROUP BY primary_return_reason
) AS return_reason_analysis
ORDER BY total_return_value DESC;
# Create a VIEW
CREATE VIEW vw_return_reason_analysis AS
SELECT
    primary_return_reason,
    SUM(return_units) AS total_return_units,
    SUM(return_value) AS total_return_value,
    AVG(return_rate) * 100 AS average_return_rate,
    AVG(average_rating) AS average_customer_rating
FROM returns_reviews
WHERE primary_return_reason IS NOT NULL
GROUP BY primary_return_reason;

SELECT *
FROM vw_return_reason_analysis
ORDER BY total_return_value DESC;

# Q12 – Identify products with poor customer satisfaction by analysing ratings, negative reviews, return rates, and sales performance.
# Basic SQL query using INNER JOIN
SELECT
    r.sku,
    r.colour_variant,
    SUM(r.return_units) AS total_return_units,
    AVG(r.average_rating) AS average_rating,
    AVG(r.negative_review_share) * 100 AS negative_review_percentage,
    AVG(r.return_rate) * 100 AS average_return_percentage,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_gross_revenue
FROM returns_reviews r
INNER JOIN sales_daily s
    ON r.record_id = s.record_id
GROUP BY
    r.sku,
    r.colour_variant
ORDER BY
    average_rating ASC,
    negative_review_percentage DESC;
# JOIN with a subquery
-- Q12: Product satisfaction analysis using a subquery

SELECT
    r.sku,
    r.colour_variant,
    r.average_rating,
    r.negative_review_share * 100 AS negative_review_percentage,
    r.return_rate * 100 AS return_percentage,
    s.total_units_sold,
    s.total_gross_revenue
FROM returns_reviews r
INNER JOIN (
    SELECT
        sku,
        colour_variant,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_gross_revenue
    FROM sales_daily
    GROUP BY sku, colour_variant
) AS s
    ON r.sku = s.sku
    AND r.colour_variant = s.colour_variant
ORDER BY
    r.average_rating ASC,
    r.negative_review_share DESC;
# Multiple JOINs with WHERE, HAVING, ORDER BY and LIMIT
SELECT
    r.sku,
    r.colour_variant,
    AVG(r.average_rating) AS average_rating,
    AVG(r.negative_review_share) * 100 AS negative_review_percentage,
    AVG(r.return_rate) * 100 AS average_return_percentage,
    SUM(r.return_units) AS total_return_units,
    SUM(s.units_sold) AS total_units_sold,
    SUM(i.closing_inventory) AS total_closing_inventory
FROM returns_reviews r
INNER JOIN sales_daily s
    ON r.record_id = s.record_id
INNER JOIN inventory_daily i
    ON s.date = i.date
    AND s.city_id = i.city_id
    AND s.channel_id = i.channel_id
    AND s.sku = i.sku
    AND s.colour_variant = i.colour_variant
WHERE
    r.average_rating IS NOT NULL
GROUP BY
    r.sku,
    r.colour_variant
HAVING
    AVG(r.average_rating) < 3.5
    AND AVG(r.negative_review_share) > 0.20
ORDER BY
    average_rating ASC,
    total_return_units DESC
LIMIT 10;

# Q13 – Analyse the impact of weather conditions, public holidays, and festivals on product sales performance.
#Basic SQL query using INNER JOIN
SELECT
    s.city,
    w.heatwave_flag,
    w.is_public_holiday,
    w.festival_name,
    ROUND(AVG(w.maximum_temperature_c), 2) AS average_temperature,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_gross_revenue,
    SUM(s.net_revenue) AS total_net_revenue
FROM sales_daily s
INNER JOIN weather_calendar w
    ON s.date = w.date
    AND s.city_id = w.city_id
GROUP BY
    s.city,
    w.heatwave_flag,
    w.is_public_holiday,
    w.festival_name
ORDER BY total_net_revenue DESC;
# JOIN with a subquery
SELECT
    w.city,
    w.heatwave_flag,
    w.is_public_holiday,
    w.festival_name,
    w.maximum_temperature_c,
    s.total_units_sold,
    s.total_gross_revenue,
    s.total_net_revenue
FROM weather_calendar w
INNER JOIN (
    SELECT
        date,
        city_id,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_gross_revenue,
        SUM(net_revenue) AS total_net_revenue
    FROM sales_daily
    GROUP BY date, city_id
) AS s
    ON w.date = s.date
    AND w.city_id = s.city_id
ORDER BY s.total_net_revenue DESC;
# Advanced JOIN using CTE and window function
WITH daily_sales AS (
    SELECT
        date,
        city_id,
        city,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_gross_revenue,
        SUM(net_revenue) AS total_net_revenue
    FROM sales_daily
    GROUP BY date, city_id, city
),

weather_sales AS (
    SELECT
        s.city,
        CASE
            WHEN w.heatwave_flag = 1 THEN 'Heatwave'
            WHEN w.rainfall_mm > 10 THEN 'Heavy Rainfall'
            WHEN w.maximum_temperature_c > 30 THEN 'High Temperature'
            ELSE 'Normal Weather'
        END AS weather_category,
        w.is_public_holiday,
        s.total_units_sold,
        s.total_gross_revenue,
        s.total_net_revenue
    FROM daily_sales s
    INNER JOIN weather_calendar w
        ON s.date = w.date
        AND s.city_id = w.city_id
),

weather_summary AS (
    SELECT
        city,
        weather_category,
        is_public_holiday,
        SUM(total_units_sold) AS total_units_sold,
        SUM(total_gross_revenue) AS total_gross_revenue,
        SUM(total_net_revenue) AS total_net_revenue
    FROM weather_sales
    GROUP BY
        city,
        weather_category,
        is_public_holiday
)

SELECT
    *,
    DENSE_RANK() OVER (
        PARTITION BY city
        ORDER BY total_net_revenue DESC
    ) AS revenue_rank
FROM weather_summary
ORDER BY city, revenue_rank;

# Q14 Analyse how competitor pricing and product discounts affect sales revenue, profit margins, and units sold.
# Basic SQL query using INNER JOIN
SELECT
    s.sku,
    s.colour_variant,
    AVG(s.selling_price) AS average_selling_price,
    AVG(s.competitor_median_price) AS average_competitor_price,
    AVG(s.discount_pct) * 100 AS average_discount_percentage,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_gross_revenue,
    SUM(s.gross_margin) AS total_gross_margin
FROM sales_daily s
INNER JOIN model_ready_daily m
    ON s.record_id = m.record_id
GROUP BY
    s.sku,
    s.colour_variant
ORDER BY total_gross_revenue DESC;
# 2. JOIN with a subquery
SELECT
    s.sku,
    s.colour_variant,
    s.total_units_sold,
    s.total_revenue,
    m.average_competitor_price,
    m.average_discount_percentage,
    m.average_price_gap
FROM (
    SELECT
        sku,
        colour_variant,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_revenue
    FROM sales_daily
    GROUP BY sku, colour_variant
) AS s
INNER JOIN (
    SELECT
        sku,
        colour_variant,
        AVG(competitor_median_price) AS average_competitor_price,
        AVG(discount_pct) * 100 AS average_discount_percentage,
        AVG(price_gap_pct) * 100 AS average_price_gap
    FROM model_ready_daily
    GROUP BY sku, colour_variant
) AS m
    ON s.sku = m.sku
    AND s.colour_variant = m.colour_variant
ORDER BY s.total_revenue DESC;
# JOIN using VIEW
CREATE OR REPLACE VIEW vw_product_pricing AS
SELECT
    sku,
    colour_variant,
    AVG(selling_price) AS average_selling_price,
    AVG(competitor_median_price) AS average_competitor_price,
    AVG(discount_pct) * 100 AS average_discount_percentage,
    AVG(price_gap_pct) * 100 AS average_price_gap
FROM sales_daily
GROUP BY
    sku,
    colour_variant;
CREATE OR REPLACE VIEW vw_product_sales_summary AS
SELECT
    sku,
    colour_variant,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(gross_margin) AS total_gross_margin
FROM sales_daily
GROUP BY
    sku,
    colour_variant;
SELECT
    p.sku,
    p.colour_variant,
    p.average_selling_price,
    p.average_competitor_price,
    p.average_discount_percentage,
    p.average_price_gap,
    s.total_units_sold,
    s.total_gross_revenue,
    s.total_gross_margin
FROM vw_product_pricing p
INNER JOIN vw_product_sales_summary s
    ON p.sku = s.sku
    AND p.colour_variant = s.colour_variant
ORDER BY s.total_gross_revenue DESC;

# 15 Identify the overall business performance across cities and products by combining sales, marketing, inventory, returns, customer reviews, and weather data.
# Basic SQL query using multiple INNER JOINs
SELECT
    s.city,
    s.channel,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_gross_revenue,
    SUM(s.net_revenue) AS total_net_revenue,
    SUM(m.ad_spend) AS total_ad_spend,
    SUM(i.closing_inventory) AS total_closing_inventory,
    SUM(r.return_units) AS total_return_units,
    AVG(r.average_rating) AS average_customer_rating,
    AVG(w.maximum_temperature_c) AS average_temperature
FROM sales_daily s
INNER JOIN marketing_daily m
    ON s.date = m.date
    AND s.city_id = m.city_id
    AND s.channel_id = m.channel_id
INNER JOIN inventory_daily i
    ON s.date = i.date
    AND s.city_id = i.city_id
    AND s.channel_id = i.channel_id
    AND s.sku = i.sku
    AND s.colour_variant = i.colour_variant
INNER JOIN returns_reviews r
    ON s.record_id = r.record_id
INNER JOIN weather_calendar w
    ON s.date = w.date
    AND s.city_id = w.city_id
GROUP BY
    s.city,
    s.channel
ORDER BY total_net_revenue DESC;
# JOIN with derived tables
SELECT
    s.city,
    s.channel,
    s.total_units_sold,
    s.total_gross_revenue,
    s.total_net_revenue,
    m.total_ad_spend,
    i.total_closing_inventory,
    r.total_return_units,
    r.average_customer_rating,
    w.average_temperature
FROM (
    SELECT
        city_id,
        channel_id,
        city,
        channel,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_gross_revenue,
        SUM(net_revenue) AS total_net_revenue
    FROM sales_daily
    GROUP BY city_id, channel_id, city, channel
) AS s
LEFT JOIN (
    SELECT
        city_id,
        channel_id,
        SUM(ad_spend) AS total_ad_spend
    FROM marketing_daily
    GROUP BY city_id, channel_id
) AS m
    ON s.city_id = m.city_id
    AND s.channel_id = m.channel_id
LEFT JOIN (
    SELECT
        city_id,
        channel_id,
        SUM(closing_inventory) AS total_closing_inventory
    FROM inventory_daily
    GROUP BY city_id, channel_id
) AS i
    ON s.city_id = i.city_id
    AND s.channel_id = i.channel_id
LEFT JOIN (
    SELECT
        city_id,
        channel_id,
        SUM(return_units) AS total_return_units,
        AVG(average_rating) AS average_customer_rating
    FROM returns_reviews
    GROUP BY city_id, channel_id
) AS r
    ON s.city_id = r.city_id
    AND s.channel_id = r.channel_id
LEFT JOIN (
    SELECT
        city_id,
        AVG(maximum_temperature_c) AS average_temperature
    FROM weather_calendar
    GROUP BY city_id
) AS w
    ON s.city_id = w.city_id
ORDER BY s.total_net_revenue DESC;
# JOIN using VIEW
CREATE OR REPLACE VIEW vw_business_sales AS
SELECT
    city_id,
    channel_id,
    city,
    channel,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(net_revenue) AS total_net_revenue
FROM sales_daily
GROUP BY city_id, channel_id, city, channel;
CREATE OR REPLACE VIEW vw_business_marketing AS
SELECT
    city_id,
    channel_id,
    SUM(ad_spend) AS total_ad_spend
FROM marketing_daily
GROUP BY city_id, channel_id;
CREATE OR REPLACE VIEW vw_business_inventory AS
SELECT
    city_id,
    channel_id,
    SUM(closing_inventory) AS total_closing_inventory
FROM inventory_daily
GROUP BY city_id, channel_id;

SELECT
    s.city,
    s.channel,
    s.total_units_sold,
    s.total_gross_revenue,
    s.total_net_revenue,
    m.total_ad_spend,
    i.total_closing_inventory,
    ROUND(
        s.total_gross_revenue / NULLIF(m.total_ad_spend, 0),
        2
    ) AS revenue_to_ad_spend_ratio
FROM vw_business_sales s
LEFT JOIN vw_business_marketing m
    ON s.city_id = m.city_id
    AND s.channel_id = m.channel_id
LEFT JOIN vw_business_inventory i
    ON s.city_id = i.city_id
    AND s.channel_id = i.channel_id
ORDER BY s.total_net_revenue DESC;

# 	Advanced Business Analysis
#Q16 – Identify the most profitable products and compare their profit margins across cities and sales channels.
# Basic JOIN
-- Q16: Identify the most profitable products
SELECT
    s.sku,
    s.colour_variant,
    s.city,
    s.channel,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_revenue,
    SUM(s.gross_margin) AS total_gross_margin,
    AVG(s.gross_margin / NULLIF(s.gross_revenue, 0)) * 100
        AS profit_margin_percentage,
    SUM(i.closing_inventory) AS total_closing_inventory
FROM sales_daily s
INNER JOIN inventory_daily i
    ON s.date = i.date
    AND s.city_id = i.city_id
    AND s.channel_id = i.channel_id
    AND s.sku = i.sku
    AND s.colour_variant = i.colour_variant
GROUP BY
    s.sku,
    s.colour_variant,
    s.city,
    s.channel
ORDER BY total_gross_margin DESC;
#Derived table with JOIN
SELECT
    s.sku,
    s.colour_variant,
    s.city,
    s.channel,
    s.total_revenue,
    s.total_gross_margin,
    i.total_inventory,
    ROUND(
        s.total_gross_margin / NULLIF(s.total_revenue, 0) * 100,
        2
    ) AS profit_margin_percentage
FROM (
    SELECT
        sku,
        colour_variant,
        city_id,
        channel_id,
        city,
        channel,
        SUM(gross_revenue) AS total_revenue,
        SUM(gross_margin) AS total_gross_margin
    FROM sales_daily
    GROUP BY sku, colour_variant, city_id, channel_id, city, channel
) AS s
INNER JOIN (
    SELECT
        sku,
        colour_variant,
        city_id,
        channel_id,
        SUM(closing_inventory) AS total_inventory
    FROM inventory_daily
    GROUP BY sku, colour_variant, city_id, channel_id
) AS i
    ON s.sku = i.sku
    AND s.colour_variant = i.colour_variant
    AND s.city_id = i.city_id
    AND s.channel_id = i.channel_id
ORDER BY s.total_gross_margin DESC;
# VIEW with JOIN
CREATE OR REPLACE VIEW vw_product_profitability AS
SELECT
    sku,
    colour_variant,
    city_id,
    channel_id,
    city,
    channel,
    SUM(gross_revenue) AS total_revenue,
    SUM(gross_margin) AS total_gross_margin,
    SUM(units_sold) AS total_units_sold
FROM sales_daily
GROUP BY
    sku, colour_variant, city_id, channel_id, city, channel;
SELECT
    p.sku,
    p.colour_variant,
    p.city,
    p.channel,
    p.total_units_sold,
    p.total_revenue,
    p.total_gross_margin,
    SUM(i.closing_inventory) AS total_inventory
FROM vw_product_profitability p
INNER JOIN inventory_daily i
    ON p.sku = i.sku
    AND p.colour_variant = i.colour_variant
    AND p.city_id = i.city_id
    AND p.channel_id = i.channel_id
GROUP BY
    p.sku, p.colour_variant, p.city, p.channel,
    p.total_units_sold, p.total_revenue, p.total_gross_margin
ORDER BY p.total_gross_margin DESC;
# Advanced CTE + JOIN + DENSE_RANK
WITH sales_summary AS (
    SELECT
        sku,
        colour_variant,
        city_id,
        channel_id,
        city,
        channel,
        SUM(gross_revenue) AS total_revenue,
        SUM(gross_margin) AS total_gross_margin,
        SUM(units_sold) AS total_units_sold
    FROM sales_daily
    GROUP BY
        sku, colour_variant, city_id, channel_id, city, channel
),

inventory_summary AS (
    SELECT
        sku,
        colour_variant,
        city_id,
        channel_id,
        SUM(closing_inventory) AS total_inventory
    FROM inventory_daily
    GROUP BY sku, colour_variant, city_id, channel_id
),

profit_analysis AS (
    SELECT
        s.*,
        i.total_inventory,
        ROUND(
            s.total_gross_margin / NULLIF(s.total_revenue, 0) * 100,
            2
        ) AS profit_margin_percentage
    FROM sales_summary s
    LEFT JOIN inventory_summary i
        ON s.sku = i.sku
        AND s.colour_variant = i.colour_variant
        AND s.city_id = i.city_id
        AND s.channel_id = i.channel_id
)

SELECT
    *,
    DENSE_RANK() OVER (
        PARTITION BY city
        ORDER BY total_gross_margin DESC
    ) AS city_profit_rank
FROM profit_analysis
ORDER BY city, city_profit_rank;

# Q17 – Identify marketing campaigns that generate high conversions but have low advertising costs.
# Basic SQL query
SELECT
    campaign_type,
    SUM(ad_spend) AS total_ad_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(add_to_cart_count) AS total_conversions,
    ROUND(SUM(ad_spend) / NULLIF(SUM(clicks), 0), 2) AS cost_per_click,
    ROUND(SUM(ad_spend) / NULLIF(SUM(add_to_cart_count), 0), 2) AS cost_per_conversion
FROM marketing_daily
GROUP BY campaign_type
ORDER BY cost_per_conversion ASC;
# Subquery
SELECT
    campaign_type,
    total_spend,
    total_clicks,
    total_conversions,
    ROUND(total_spend / NULLIF(total_conversions, 0), 2) AS cost_per_conversion
FROM (
    SELECT
        campaign_type,
        SUM(ad_spend) AS total_spend,
        SUM(clicks) AS total_clicks,
        SUM(add_to_cart_count) AS total_conversions
    FROM marketing_daily
    GROUP BY campaign_type
) AS campaign_summary
ORDER BY cost_per_conversion ASC;
# View
CREATE OR REPLACE VIEW vw_campaign_conversion AS
SELECT
    campaign_type,
    SUM(ad_spend) AS total_ad_spend,
    SUM(clicks) AS total_clicks,
    SUM(add_to_cart_count) AS total_conversions
FROM marketing_daily
GROUP BY campaign_type;
SELECT
    campaign_type,
    total_ad_spend,
    total_clicks,
    total_conversions,
    ROUND(total_ad_spend / NULLIF(total_conversions, 0), 2) AS cost_per_conversion
FROM vw_campaign_conversion
ORDER BY cost_per_conversion ASC;
#Stored Procedure
DELIMITER //

CREATE PROCEDURE sp_campaign_conversion()
BEGIN
    SELECT
        campaign_type,
        SUM(ad_spend) AS total_ad_spend,
        SUM(clicks) AS total_clicks,
        SUM(add_to_cart_count) AS total_conversions,
        ROUND(SUM(ad_spend) /
              NULLIF(SUM(add_to_cart_count), 0), 2) AS cost_per_conversion
    FROM marketing_daily
    GROUP BY campaign_type
    HAVING SUM(add_to_cart_count) > 0
    ORDER BY cost_per_conversion ASC;
END //

DELIMITER ;
CALL sp_campaign_conversion();
# 18 Identify products with high demand, frequent stockouts, and potential lost revenue.
# Basic SQL query with JOIN
SELECT
    s.sku,
    s.colour_variant,
    SUM(s.potential_demand) AS total_demand,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.lost_sales_units) AS total_lost_sales,
    SUM(i.stockout_hours) AS total_stockout_hours,
    ROUND(SUM(s.lost_sales_units * s.selling_price), 2) AS estimated_lost_revenue
FROM sales_daily s
INNER JOIN inventory_daily i
    ON s.record_id = i.record_id
GROUP BY s.sku, s.colour_variant
ORDER BY estimated_lost_revenue DESC;
# Subquery with JOIN
SELECT
    s.sku,
    s.colour_variant,
    s.total_demand,
    s.total_lost_sales,
    i.total_stockout_hours,
    i.avg_inventory
FROM (
    SELECT
        sku, colour_variant,
        SUM(potential_demand) AS total_demand,
        SUM(lost_sales_units) AS total_lost_sales
    FROM sales_daily
    GROUP BY sku, colour_variant
) AS s
INNER JOIN (
    SELECT
        sku, colour_variant,
        SUM(stockout_hours) AS total_stockout_hours,
        AVG(closing_inventory) AS avg_inventory
    FROM inventory_daily
    GROUP BY sku, colour_variant
) AS i
    ON s.sku = i.sku
    AND s.colour_variant = i.colour_variant
ORDER BY s.total_lost_sales DESC;
# View
CREATE OR REPLACE VIEW vw_product_lost_sales AS
SELECT
    sku,
    colour_variant,
    SUM(potential_demand) AS total_demand,
    SUM(units_sold) AS total_units_sold,
    SUM(lost_sales_units) AS total_lost_sales,
    ROUND(SUM(lost_sales_units * selling_price), 2) AS estimated_lost_revenue
FROM sales_daily
GROUP BY sku, colour_variant;
SELECT
    v.sku,
    v.colour_variant,
    v.total_demand,
    v.total_units_sold,
    v.total_lost_sales,
    v.estimated_lost_revenue,
    i.total_stockout_hours
FROM vw_product_lost_sales v
INNER JOIN (
    SELECT
        sku, colour_variant,
        SUM(stockout_hours) AS total_stockout_hours
    FROM inventory_daily
    GROUP BY sku, colour_variant
) i
    ON v.sku = i.sku
    AND v.colour_variant = i.colour_variant
ORDER BY v.estimated_lost_revenue DESC;
# Q19 – Analyse delivery performance and its relationship with customer satisfaction and product returns.
# Basic SQL query with JOIN
SELECT
    s.sku,
    s.colour_variant,
    AVG(s.average_delivery_days) AS avg_delivery_days,
    SUM(s.units_sold) AS total_units_sold,
    SUM(r.return_units) AS total_return_units,
    ROUND(AVG(r.return_rate) * 100, 2) AS return_percentage,
    ROUND(AVG(r.average_rating), 2) AS avg_customer_rating,
    ROUND(AVG(r.negative_review_share) * 100, 2) AS negative_review_pct
FROM sales_daily s
INNER JOIN returns_reviews r
    ON s.record_id = r.record_id
GROUP BY s.sku, s.colour_variant
ORDER BY avg_delivery_days DESC;
# Subquery with JOIN
SELECT
    s.sku,
    s.colour_variant,
    s.avg_delivery_days,
    s.total_units_sold,
    r.total_return_units,
    r.avg_return_rate,
    r.avg_rating,
    r.negative_review_share
FROM (
    SELECT
        sku, colour_variant,
        AVG(average_delivery_days) AS avg_delivery_days,
        SUM(units_sold) AS total_units_sold
    FROM sales_daily
    GROUP BY sku, colour_variant
) AS s
INNER JOIN (
    SELECT
        sku, colour_variant,
        SUM(return_units) AS total_return_units,
        AVG(return_rate) AS avg_return_rate,
        AVG(average_rating) AS avg_rating,
        AVG(negative_review_share) AS negative_review_share
    FROM returns_reviews
    GROUP BY sku, colour_variant
) AS r
    ON s.sku = r.sku
    AND s.colour_variant = r.colour_variant
ORDER BY s.avg_delivery_days DESC;
# CTE
WITH delivery_cte AS (
    SELECT
        sku, colour_variant,
        AVG(average_delivery_days) AS avg_delivery_days,
        SUM(units_sold) AS total_units_sold
    FROM sales_daily
    GROUP BY sku, colour_variant
),
review_cte AS (
    SELECT
        sku, colour_variant,
        SUM(return_units) AS total_return_units,
        AVG(return_rate) AS avg_return_rate,
        AVG(average_rating) AS avg_rating,
        AVG(negative_review_share) AS negative_review_share
    FROM returns_reviews
    GROUP BY sku, colour_variant
)
SELECT
    d.sku,
    d.colour_variant,
    d.avg_delivery_days,
    d.total_units_sold,
    r.total_return_units,
    ROUND(r.avg_return_rate * 100, 2) AS return_percentage,
    ROUND(r.avg_rating, 2) AS avg_rating,
    ROUND(r.negative_review_share * 100, 2) AS negative_review_pct
FROM delivery_cte d
INNER JOIN review_cte r
    ON d.sku = r.sku
    AND d.colour_variant = r.colour_variant
ORDER BY d.avg_delivery_days DESC;

# Q20 – Analyse seasonal, weekend, payday, holiday, and festival-based sales opportunities.'
# Basic SQL query with JOIN
SELECT
    s.city,
    s.month,
    s.is_weekend,
    s.is_payday_window,
    s.is_public_holiday,
    s.festival_name,
    SUM(s.units_sold) AS total_units_sold,
    SUM(s.gross_revenue) AS total_revenue,
    AVG(w.maximum_temperature_c) AS avg_temperature,
    AVG(w.rainfall_mm) AS avg_rainfall
FROM sales_daily s
LEFT JOIN weather_calendar w
    ON s.date = w.date
    AND s.city_id = w.city_id
GROUP BY
    s.city, s.month, s.is_weekend,
    s.is_payday_window, s.is_public_holiday,
    s.festival_name
ORDER BY total_revenue DESC;
# Subquery / Derived Table with JOIN
SELECT
    s.city,
    s.month,
    s.is_weekend,
    s.is_payday_window,
    s.is_public_holiday,
    s.total_units_sold,
    s.total_revenue,
    w.avg_temperature,
    w.avg_rainfall
FROM (
    SELECT
        city_id, city, month, is_weekend,
        is_payday_window, is_public_holiday,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_revenue
    FROM sales_daily
    GROUP BY city_id, city, month,
             is_weekend, is_payday_window, is_public_holiday
) AS s
LEFT JOIN (
    SELECT
        city_id,
        AVG(maximum_temperature_c) AS avg_temperature,
        AVG(rainfall_mm) AS avg_rainfall
    FROM weather_calendar
    GROUP BY city_id
) AS w
    ON s.city_id = w.city_id
ORDER BY s.total_revenue DESC;
#CTE with JOIN
WITH sales_cte AS (
    SELECT
        date, city_id, city, month,
        is_weekend, is_payday_window,
        is_public_holiday, festival_name,
        SUM(units_sold) AS total_units_sold,
        SUM(gross_revenue) AS total_revenue
    FROM sales_daily
    GROUP BY date, city_id, city, month,
             is_weekend, is_payday_window,
             is_public_holiday, festival_name
),
weather_cte AS (
    SELECT
        date, city_id,
        maximum_temperature_c, rainfall_mm,
        heatwave_flag
    FROM weather_calendar
)
SELECT
    s.city, s.month, s.is_weekend,
    s.is_payday_window, s.is_public_holiday,
    s.festival_name,
    SUM(s.total_units_sold) AS total_units_sold,
    SUM(s.total_revenue) AS total_revenue,
    AVG(w.maximum_temperature_c) AS avg_temperature,
    AVG(w.rainfall_mm) AS avg_rainfall
FROM sales_cte s
LEFT JOIN weather_cte w
    ON s.date = w.date
    AND s.city_id = w.city_id
GROUP BY s.city, s.month, s.is_weekend,
         s.is_payday_window, s.is_public_holiday,
         s.festival_name
ORDER BY total_revenue DESC;





















SELECT
    sku,
    colour_variant,
    SUM(units_sold) AS total_units_sold,
    SUM(gross_revenue) AS total_revenue,
    ROUND(AVG(selling_price), 2) AS avg_selling_price
FROM sales_daily
GROUP BY sku, colour_variant
ORDER BY total_units_sold DESC
LIMIT 10;



SELECT
    s.channel,
    SUM(s.gross_revenue) AS total_revenue,
    SUM(m.ad_spend) AS total_ad_spend,
    SUM(s.gross_revenue) /
        NULLIF(SUM(m.ad_spend), 0) AS revenue_ad_ratio
FROM sales_daily s
JOIN (
    SELECT
        date,
        city_id,
        channel_id,
        SUM(ad_spend) AS ad_spend
    FROM marketing_daily
    GROUP BY date, city_id, channel_id
) m
ON s.date = m.date
AND s.city_id = m.city_id
AND s.channel_id = m.channel_id
GROUP BY s.channel
ORDER BY revenue_ad_ratio DESC;




SELECT
    campaign_type,
    SUM(ad_spend) AS total_ad_spend,
    SUM(add_to_cart_count) AS total_conversions,
    SUM(ad_spend) /
        NULLIF(SUM(add_to_cart_count), 0) AS cost_per_conversion
FROM marketing_daily
GROUP BY campaign_type
ORDER BY cost_per_conversion ASC;



SELECT
    sku,
    SUM(closing_inventory) AS total_closing_inventory,
    SUM(stockout_hours) AS total_stockout_hours
FROM inventory_daily
GROUP BY sku
HAVING AVG(closing_inventory) < 100
AND SUM(stockout_hours) > 0
ORDER BY total_stockout_hours DESC;



SELECT
    sku,
    SUM(gross_revenue) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(gross_revenue) DESC
    ) AS product_rank
FROM sales_daily
GROUP BY sku
LIMIT 10;

select sku from dim_product where sku like "%a";
show tables;
select * from dim_product;
