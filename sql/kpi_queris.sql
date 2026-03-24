-- Total Orders
SELECT COUNT(*) AS total_orders FROM orders;

-- Cancel Rate
SELECT 
ROUND(100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancel_rate
FROM orders;

-- Late Rate
SELECT 
ROUND(100.0 * SUM(CASE WHEN actual_delivery_minutes > promised_eta_minutes THEN 1 ELSE 0 END) / COUNT(*), 2) AS late_rate
FROM orders;

-- Orders by City
SELECT city, COUNT(*) AS total_orders
FROM orders
GROUP BY city;

-- Avg Delay by City
SELECT city,
ROUND(AVG(actual_delivery_minutes - promised_eta_minutes), 2) AS avg_delay
FROM orders
GROUP BY city
ORDER BY avg_delay DESC;