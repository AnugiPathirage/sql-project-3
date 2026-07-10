-- Query 1: Filter delivered orders
SELECT OrderID, Product, TotalPrice, OrderStatus
FROM orders
WHERE OrderStatus = 'Delivered';

-- Query 2: High-value orders, sorted
SELECT OrderID, Product, TotalPrice
FROM orders
WHERE TotalPrice > 2000
ORDER BY TotalPrice DESC;

-- Query 3: Revenue and averages by payment method
SELECT PaymentMethod,
       COUNT(*) AS num_orders,
       ROUND(AVG(TotalPrice), 2) AS avg_order_value,
       ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM orders
GROUP BY PaymentMethod
ORDER BY total_revenue DESC;

-- Query 4: Referral sources with more than 230 orders (HAVING)
SELECT ReferralSource, COUNT(*) AS num_orders
FROM orders
GROUP BY ReferralSource
HAVING COUNT(*) > 230
ORDER BY num_orders DESC;

-- Query 5: COUNT vs NULLs demo
SELECT COUNT(*) AS total_orders,
       COUNT(CouponCode) AS orders_with_coupon,
       COUNT(*) - COUNT(CouponCode) AS orders_without_coupon
FROM orders;