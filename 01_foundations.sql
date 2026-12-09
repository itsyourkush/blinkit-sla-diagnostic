

SELECT *
FROM dark_stores
WHERE city = 'Mumbai';

SELECT DISTINCT cluster
FROM dark_stores;
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';
SELECT order_id, store_id, delivery_minutes
FROM orders
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

SELECT *
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15;


-- Query F: Orders having no delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;


-- Query G: Calculate minutes over SLA
SELECT order_id,
       delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';

