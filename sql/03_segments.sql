
-- Blinkit Delivery SLA Diagnostic
-- Part B: Segmentation and Ranking

WITH cell_performance AS (
    SELECT
        s.city,
        s.cluster,
        h.band,
        s.cluster || ' - ' || h.band AS cell_label,
        COUNT(o.delivery_minutes) AS delivered_orders,
        SUM(CASE WHEN o.delivery_minutes <= 10
            THEN 1 ELSE 0 END) AS within_sla_orders,
        ROUND(
            100.0 * SUM(CASE WHEN o.delivery_minutes <= 10
                THEN 1 ELSE 0 END)
            / COUNT(o.delivery_minutes), 2
        ) AS compliance_pct,
        ROUND(AVG(o.delivery_minutes), 2) AS avg_minutes
    FROM orders o
    JOIN dark_stores s ON o.store_id = s.store_id
    JOIN hour_bands h
        ON strftime('%H', o.order_ts) = h.hour_text
    WHERE o.status = 'Delivered'
    GROUP BY s.city, s.cluster, h.band
    HAVING COUNT(o.delivery_minutes) >= 150
),
ranked_cells AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY city ORDER BY compliance_pct ASC
        ) AS rank_city,
        RANK() OVER (
            ORDER BY compliance_pct ASC
        ) AS rank_overall
    FROM cell_performance
)
SELECT *
FROM ranked_cells
ORDER BY rank_overall;
