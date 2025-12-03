# 6. Analysis based on the payments:

# 1. Find the month on month no. of orders placed using different payment types.
SELECT 
p.payment_type,  
EXTRACT(YEAR From order_purchase_timestamp) as year,
EXTRACT(MONTH From order_purchase_timestamp) as month,
COUNT(o.order_id) as no_of_orders
FROM `TARGET_SQL.orders` as o 
JOIN `TARGET_SQL.payments` as p 
ON o.order_id = p.order_id
GROUP by  payment_type, year, month
ORDER BY payment_type, year, month DESC;


#2. Find the no. of orders placed on the basis of the payment installments that have been paid.
SELECT 
payment_installments, 
COUNT(order_id) as num_of_orders
FROM `TARGET_SQL.payments` 
GROUP BY payment_installments;

