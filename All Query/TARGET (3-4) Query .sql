# 3. Evolution of E-commerce orders in the Brazil region:

# 1. Get the month on month no. of orders placed in each state.

SELECT 
EXTRACT (YEAR FROM order_purchase_timestamp) as year,
EXTRACT (MONTH FROM order_purchase_timestamp) as month,
COUNT(*)
FROM `TARGET_SQL.orders`
GROUP BY year, month
ORDER BY year, month;

# 2. How are the customers distributed across all the states?

SELECT 
customer_city, customer_state, 
COUNT(DISTINCT customer_id) as customer_count
FROM `TARGET_SQL.customers`
GROUP BY customer_city, customer_state
Order by customer_count DESC;


# 4. Impact on Economy: Analyze the money movement by e-commerce by looking at order prices, freight and others.

# 1. Get the % increase in the cost of orders from year 2017 to 2018 (include months between Jan to Aug only).
# You can use the "payment_value" column in the payments table to get the cost of orders.

# Step 1: Calculate total payments per year

WITH yearly_totals as (
SELECT 
EXTRACT (YEAR From o.order_purchase_timestamp) as year,
SUM(p.payment_value) as total_payment
FROM `TARGET_SQL.orders` as o
JOIN `TARGET_SQL.payments` as p 
ON p.order_id = o.order_id
Where EXTRACT (YEAR From o.order_purchase_timestamp) in (2017, 2018)
And EXTRACT (MONTH From o.order_purchase_timestamp) Between 1 And 8
Group by year
Order by total_payment 
),

# Step 2: Use LEAD Window Function to compare each year's payments with the previous year

yearly_comparison AS (
SELECT 
year, total_payment, 
LEAD(total_payment) OVER (Order by year desc) as prev_year_payment
FROM yearly_totals
)


# Step 3: Calculate % increase

SELECT 
ROUND(((total_payment - prev_year_payment) / prev_year_payment) * 100, 2) 
FROM yearly_comparison;


# 2. Calculate the Total & Average value of order price for each state.
# 3. Calculate the Total & Average value of order freight for each state.
 

Select 
c.customer_state, 
SUM(price) as sum_price,
AVG(price) as avg_price,
SUM(freight_value) as sum_freight_value,
AVG(freight_value) as avg_freight_value
FROM `TARGET_SQL.orders` as o
JOIN `TARGET_SQL.order_items` as oi 
On o.order_id = oi.order_id
JOIN `TARGET_SQL.customers` as c
On o.customer_id = c.customer_id
Group by c.customer_state;




