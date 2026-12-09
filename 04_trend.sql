
-- A. Daily SLA compliance for all 28 days

SELECT
    order_date,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date ASC;


-- B. SLA compliance for the first 7 days

SELECT
    'First 7 Days' AS period,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
AND order_date BETWEEN '2026-10-05' AND '2026-10-11';


-- C. SLA compliance for the last 7 days

SELECT
    'Last 7 Days' AS period,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
AND order_date BETWEEN '2026-10-26' AND '2026-11-01';
