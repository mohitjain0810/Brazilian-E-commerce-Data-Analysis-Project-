# Import the dataset and do usual exploratory analysis steps like checking the
# 1. structure & characteristics of the dataset:
# 1. Data type of all columns in the "customers" table.

SELECT * FROM `TARGET_SQL.customers` 
LIMIT 10;

SELECT * FROM `TARGET_SQL.geolocation` LIMIT 5;


# 2. Get the time range between which the orders were placed.
SELECT 
MIN(order_purchase_timestamp) as start_time,
MAX(order_purchase_timestamp) as end_time
FROM `TARGET_SQL.orders`;



# 3. Count the Cities & States of customers who ordered during the given period.
SELECT 
c.customer_city, c.customer_state, 
FROM `TARGET_SQL.orders` as o
JOIN `TARGET_SQL.customers` as c
On o.customer_id = c.customer_id
WHERE EXTRACT (YEAR from o.order_purchase_timestamp) = 2018
AND EXTRACT(MONTH From o.order_purchase_timestamp) BETWEEN 1 AND 3;

-- or 

SELECT
    COUNT(DISTINCT CONCAT(c.customer_city, ', ', c.customer_state)) AS distinct_city_state_count
FROM
    `TARGET_SQL.orders` AS o
JOIN
    `TARGET_SQL.customers` AS c
ON
    o.customer_id = c.customer_id
WHERE
    EXTRACT(YEAR FROM o.order_purchase_timestamp) = 2018
    AND EXTRACT(MONTH FROM o.order_purchase_timestamp) BETWEEN 1 AND 3;


# 2. In-depth Exploration:

# 1. Is there a growing trend in the no. of orders placed over the past years?
SELECT 
EXTRACT(MONTH FROM order_purchase_timestamp) as month, 
COUNT(order_id) as order_num
FROM `TARGET_SQL.orders`
GROUP BY EXTRACT(month FROM order_purchase_timestamp)
ORDER BY order_num;

# 2. Can we see some kind of monthly seasonality in terms of the no. of orders being placed? -> as it as 1st question.

# 3. During what time of the day, do the Brazilian customers mostly place their orders? (Dawn, Morning, Afternoon or Night)
-- ■ 0-6 hrs : Dawn
-- ■ 7-12 hrs : Mornings
-- ■ 13-18 hrs : Afternoon
-- ■ 19-23 hrs : Night

SELECT 
EXTRACT(HOUR FROM order_purchase_timestamp) as time, 
COUNT(order_id) as order_num
FROM `TARGET_SQL.orders`
GROUP BY EXTRACT(HOUR FROM order_purchase_timestamp)
ORDER BY order_num;

-- or 

SELECT
    CASE
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 0 AND 6 THEN 'Dawn (0-6 hrs)'
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 7 AND 12 THEN 'Morning (7-12 hrs)'
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 13 AND 18 THEN 'Afternoon (13-18 hrs)'
        WHEN EXTRACT(HOUR FROM order_purchase_timestamp) BETWEEN 19 AND 23 THEN 'Night (19-23 hrs)'
        ELSE 'Unknown'
    END AS time_of_day,
    COUNT(order_id) AS order_num
FROM
    `TARGET_SQL.orders`
GROUP BY
    time_of_day -- Fix: Grouping by the category alias
ORDER BY
    order_num DESC;







