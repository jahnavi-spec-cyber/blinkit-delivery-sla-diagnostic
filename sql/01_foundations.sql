
-- Blinkit Delivery SLA Diagnostic
-- Part B: Foundations

-- 1. Mumbai stores
SELECT * FROM dark_stores
WHERE city = 'Mumbai';

-- 2. Unique clusters
SELECT DISTINCT cluster FROM dark_stores
ORDER BY cluster;

-- 3. Powai stores
SELECT * FROM dark_stores
WHERE store_name LIKE '%Powai%';

-- 4. Five longest deliveries
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

-- 5. Deliveries between 11 and 15 minutes
SELECT COUNT(*) AS orders_11_to_15_minutes
FROM orders
WHERE status = 'Delivered'
AND delivery_minutes BETWEEN 11 AND 15;

-- 6. Orders with no delivery time
SELECT COUNT(*) AS orders_without_delivery_time
FROM orders
WHERE delivery_minutes IS NULL;

-- 7. Minutes over SLA
SELECT order_id, delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';
