SELECT --- Задание 1 ---
    category, 
    COUNT(product_id) AS products_count
FROM Products
GROUP BY category;
SELECT --- Задание 2 ---
    SUM(quantity * price_per_unit) AS total_revenue
FROM Order_Items;
SELECT --- Задание 3 ---
    c.full_name, 
    COUNT(o.order_id) AS orders_count
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name;
SELECT --- Задание 4 ---
    SUM(quantity * price_per_unit) / COUNT(DISTINCT order_id) AS average_check
FROM Order_Items;
SELECT --- Задание 5 ---
    status, 
    COUNT(order_id) AS orders_count
FROM Orders
GROUP BY status;
SELECT --- Задание 6 ---
    category, 
    COUNT(product_id) AS products_count
FROM Products
GROUP BY category
HAVING COUNT(product_id) > 1;
SELECT --- Задание 7 ---
    c.full_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name
HAVING COUNT(o.order_id) > 1;
SELECT --- Задание 8 ---
    p.product_name, 
    SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;
