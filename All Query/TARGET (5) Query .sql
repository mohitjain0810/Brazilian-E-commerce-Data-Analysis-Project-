# 5. Analysis based on sales, freight and delivery time.
# 1. Find the no. of days taken to deliver each order from the order’s purchase date as delivery time. 
#  Also, calculate the difference (in days) between the estimated & actual delivery date of an order.
-- Do this in a single query.
-- You can calculate the delivery time and the difference between the
-- estimated & actual delivery date using the given formula:

-- ■ time_to_deliver = order_delivered_customer_date -
-- order_purchase_timestamp
-- ■ diff_estimated_delivery = order_delivered_customer_date -
-- order_estimated_delivery_date


# Calculate days between purchasing, delivering and estimated delivery.
SELECT order_id,
DATE_DIFF(DATE(order_delivered_customer_date), DATE(order_purchase_timestamp), DAY) as days_to_delivery,
DATE_DIFF(DATE(order_delivered_customer_date), DATE(order_estimated_delivery_date), DAY) as diff_estimated_delivery
FROM `TARGET_SQL.orders`;



# 2. Find out the top 5 states with the highest & lowest average freight value.

SELECT c.customer_state, AVG(freight_value) as avg_freight_value
FROM `TARGET_SQL.orders` as o
JOIN `TARGET_SQL.order_items` as oi 
On o.order_id = oi.order_id
JOIN `TARGET_SQL.customers` as c
On o.customer_id = c.customer_id
GROUP By c.customer_state
ORDER BY avg_freight_value DESC
LIMIT 5;

# 3. Find out the top 5 states with the highest & lowest average delivery time. 

SELECT c.customer_state,
AVG(EXTRACT(DATE FROM o.order_delivered_customer_date) - EXTRACT(DATE FROM o.order_purchase_timestamp)) as avg_time_to_delivery
FROM `TARGET_SQL.orders` as o
JOIN `TARGET_SQL.order_items` as oi 
On o.order_id = oi.order_id
JOIN `TARGET_SQL.customers` as c
On o.customer_id = c.customer_id
GROUP By c.customer_state
ORDER BY avg_time_to_delivery ASC
LIMIT 5;



