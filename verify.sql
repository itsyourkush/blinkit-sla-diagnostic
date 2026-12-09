
-- Database verification

-- 1. Count all dark stores
SELECT COUNT(*) AS total_stores
FROM dark_stores;
-- Expected result: 13

-- 2. Count operating hours
SELECT COUNT(*) AS total_hours
FROM hour_bands;
-- Expected result: 17

-- 3. Count total orders
SELECT COUNT(*) AS total_orders
FROM orders;
-- Expected result: 6000

-- 4. Count orders by delivery status
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;
-- Expected results:
-- Cancelled: 384
-- Delivered: 5616
