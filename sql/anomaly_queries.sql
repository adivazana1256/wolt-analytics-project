-- Extreme delays
SELECT *
FROM orders
WHERE actual_delivery_minutes - promised_eta_minutes > 30;

-- High delay couriers
SELECT courier_id,
       AVG(actual_delivery_minutes - promised_eta_minutes) AS avg_delay
FROM orders
GROUP BY courier_id
HAVING avg_delay > 20;

-- High cancellation cities
SELECT city,
       COUNT(*) AS total_orders,
       SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM orders
GROUP BY city
HAVING cancelled > 50;