
-- A1. Overall SLA compliance (<= 10 minutes)

SELECT
    COUNT(delivery_minutes) AS delivered_orders,
    SUM(within_sla) AS within_sla_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders;


-- A2. Overall compliance using strict < 10 rule

SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(delivery_minutes) FROM orders), 2
    ) AS strict_compliance_pct
FROM orders
WHERE delivery_minutes < 10;


-- B1. Compliance by city

SELECT
    s.city,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS s
    ON o.store_id = s.store_id
GROUP BY s.city
ORDER BY compliance_pct ASC;


-- B2. Compliance by cluster

SELECT
    s.city,
    s.cluster,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS s
    ON o.store_id = s.store_id
GROUP BY s.city, s.cluster
ORDER BY compliance_pct ASC;


-- C. Compliance by hour band

SELECT
    h.band,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN hour_bands AS h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band
ORDER BY compliance_pct ASC;


-- D. Compliance by product category
-- Only categories with more than 1000 delivered orders

SELECT
    category,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2
    ) AS compliance_pct
FROM orders
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct ASC;


-- E. Orders handled by every store
-- Include stores with zero orders

SELECT
    s.store_id,
    s.store_name,
    s.city,
    s.cluster,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores AS s
LEFT JOIN orders AS o
    ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name, s.city, s.cluster
ORDER BY orders_handled ASC, s.store_id ASC;
