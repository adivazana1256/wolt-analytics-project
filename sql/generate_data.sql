-- יצירת 1000 הזמנות בצורה אוטומטית

WITH RECURSIVE numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 1000
)

INSERT INTO orders
SELECT
    n AS order_id,
    (n % 5) + 1 AS customer_id,
    (n % 5) + 1 AS restaurant_id,
    (n % 5) + 1 AS courier_id,

    DATETIME('2024-03-01', '+' || (n % 24) || ' hours') AS order_time,
    DATETIME('2024-03-01', '+' || (n % 24 + 1) || ' hours') AS accepted_time,
    DATETIME('2024-03-01', '+' || (n % 24 + 2) || ' hours') AS prep_start_time,
    DATETIME('2024-03-01', '+' || (n % 24 + 10) || ' minutes') AS ready_time,
    DATETIME('2024-03-01', '+' || (n % 24 + 15) || ' minutes') AS pickup_time,
    DATETIME('2024-03-01', '+' || (n % 24 + 30 + (n % 20)) || ' minutes') AS delivered_time,

    30 AS promised_eta_minutes,
    30 + (n % 40) AS actual_delivery_minutes,

    50 + (n % 100) AS order_amount,
    10 AS delivery_fee,
    (n % 10) AS discount_amount,

    CASE 
        WHEN n % 10 = 0 THEN 'Cancelled'
        ELSE 'Delivered'
    END AS order_status,

    CASE 
        WHEN n % 10 = 0 THEN 'Late delivery'
        ELSE NULL
    END AS cancel_reason,

    CASE 
        WHEN n % 3 = 0 THEN 'Tel Aviv'
        WHEN n % 3 = 1 THEN 'Haifa'
        ELSE 'Jerusalem'
    END AS city,

    CASE 
        WHEN n % 2 = 0 THEN 'Center'
        ELSE 'North'
    END AS zone

FROM numbers;