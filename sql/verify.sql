-- Blinkit Delivery SLA Diagnostic
-- Verification queries

-- 1. Check total orders by status
SELECT
    status,
    COUNT(*) AS order_count
FROM orders
GROUP BY status;

-- 2. Check delivered and cancelled totals
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders;

-- 3. Check overall SLA compliance
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN within_sla = 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS overall_compliance_pct
FROM orders
WHERE status = 'Delivered';

-- 4. Check cancelled orders have no delivery time
SELECT COUNT(*) AS cancelled_with_delivery_time
FROM orders
WHERE status = 'Cancelled'
AND delivery_minutes IS NOT NULL;

-- 5. Check delivered orders with missing delivery time
SELECT COUNT(*) AS delivered_without_delivery_time
FROM orders
WHERE status = 'Delivered'
AND delivery_minutes IS NULL;

-- 6. Check SLA boundary: exactly 10 minutes
SELECT COUNT(*) AS exactly_10_minutes
FROM orders
WHERE status = 'Delivered'
AND delivery_minutes = 10;

-- 7. Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM orders;
