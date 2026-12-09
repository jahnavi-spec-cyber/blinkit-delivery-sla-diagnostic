
-- Blinkit Delivery SLA Diagnostic
-- Part B: Daily Delivery Trends

SELECT
    order_date,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        100.0 * SUM(CASE
            WHEN delivery_minutes <= 10 THEN 1 ELSE 0
        END) / COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;
