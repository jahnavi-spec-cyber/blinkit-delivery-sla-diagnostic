
-- Blinkit Delivery SLA Diagnostic
-- Part B: Aggregations and Joins

-- 1. Overall SLA compliance
SELECT
    COUNT(*) AS total_orders,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(100.0 * SUM(CASE WHEN delivery_minutes <= 10
    THEN 1 ELSE 0 END) / COUNT(delivery_minutes), 2)
    AS overall_compliance_pct
FROM orders;

-- 2. City-wise compliance
SELECT s.city,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(100.0 * SUM(CASE WHEN o.delivery_minutes <= 10
       THEN 1 ELSE 0 END) / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
JOIN dark_stores s ON o.store_id = s.store_id
WHERE o.status = 'Delivered'
GROUP BY s.city
ORDER BY compliance_pct DESC;

-- 3. Cluster-wise compliance
SELECT s.city, s.cluster,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(100.0 * SUM(CASE WHEN o.delivery_minutes <= 10
       THEN 1 ELSE 0 END) / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
JOIN dark_stores s ON o.store_id = s.store_id
WHERE o.status = 'Delivered'
GROUP BY s.city, s.cluster
ORDER BY compliance_pct ASC;

-- 4. Time-band compliance
SELECT h.band,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(100.0 * SUM(CASE WHEN o.delivery_minutes <= 10
       THEN 1 ELSE 0 END) / COUNT(o.delivery_minutes), 2)
       AS compliance_pct
FROM orders o
JOIN hour_bands h ON strftime('%H', o.order_ts) = h.hour_text
WHERE o.status = 'Delivered'
GROUP BY h.band
ORDER BY compliance_pct ASC;

-- 5. Category compliance for categories with >1000 delivered orders
SELECT category,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(100.0 * SUM(CASE WHEN delivery_minutes <= 10
       THEN 1 ELSE 0 END) / COUNT(delivery_minutes), 2)
       AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct ASC;

-- 6. Store order volumes, including inactive stores
SELECT s.store_id, s.store_name, s.cluster,
       COUNT(o.order_id) AS total_orders
FROM dark_stores s
LEFT JOIN orders o ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name, s.cluster
ORDER BY total_orders ASC;
