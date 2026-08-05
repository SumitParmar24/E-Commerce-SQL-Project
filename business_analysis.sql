USE ecommerce_db;

-- ============================================
-- BUSINESS ANALYSIS QUERIES
-- ============================================

-- Top 10 Most Ordered Products
SELECT product_name,
       COUNT(order_item_id) AS total_orders
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY oi.product_id
ORDER BY total_orders DESC
LIMIT 10;

-- Bottom 10 Least Ordered Products
SELECT product_name,
       COUNT(order_item_id) AS total_orders
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY oi.product_id
ORDER BY total_orders
LIMIT 10;

-- Top 5 Customers by Spending
SELECT first_name,
       SUM(total_amount) AS total_spending
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_spending DESC
LIMIT 5;

-- Monthly Sales
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS total_sales
FROM orders
GROUP BY MONTH(order_date);

-- Revenue by Category
SELECT category_name,
       SUM(oi.price * oi.quantity) AS total_revenue
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY c.category_id;

-- Revenue by Brand
SELECT brand,
       SUM(oi.price * oi.quantity) AS total_revenue
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id
GROUP BY brand;

-- Revenue by Payment Method
SELECT payment_method,
       SUM(total_amount) AS total_amount
FROM payments p
INNER JOIN orders o
ON p.order_id = o.order_id
GROUP BY payment_method;

-- Average Order Value
SELECT AVG(total_amount) AS average_order_value
FROM orders;

-- Customer Lifetime Value (CLV)
SELECT
(
    SELECT AVG(total_amount)
    FROM orders
)
*
(
    SELECT COUNT(order_id) /
           COUNT(DISTINCT user_id)
    FROM orders
)
AS customer_lifetime_value;

-- Lowest Stock Products
SELECT product_name,
       stock_quantity
FROM products
ORDER BY stock_quantity
LIMIT 3;

-- Products Never Sold
SELECT product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- Cancelled Order Percentage
SELECT
COUNT(*) /
(
SELECT COUNT(*)
FROM orders
)
*100 AS cancelled_order_percentage
FROM orders
WHERE order_status='cancelled';

-- Successful Order Percentage
SELECT
COUNT(*) /
(
SELECT COUNT(*)
FROM orders
)
*100 AS successful_order_percentage
FROM orders
WHERE order_status='delivered';

-- Average Delivery Days
SELECT
AVG(DATEDIFF(delivery_date,shipment_date))
AS average_delivery_days
FROM shipments
WHERE delivery_date IS NOT NULL;

-- Highest Rated Products
SELECT product_name,
       rating
FROM products p
INNER JOIN reviews r
ON p.product_id=r.product_id
WHERE rating=
(
SELECT MAX(rating)
FROM reviews
);

-- Lowest Rated Products
SELECT product_name,
       rating
FROM products p
INNER JOIN reviews r
ON p.product_id=r.product_id
WHERE rating=
(
SELECT MIN(rating)
FROM reviews
);

-- Products with Most Reviews
SELECT product_name,
       COUNT(rating) AS total_reviews
FROM products p
INNER JOIN reviews r
ON p.product_id=r.product_id
GROUP BY r.product_id
ORDER BY total_reviews DESC;

-- Average Rating by Category
SELECT category_name,
       AVG(rating) AS average_rating
FROM reviews r
INNER JOIN products p
ON r.product_id=p.product_id
INNER JOIN categories c
ON p.category_id=c.category_id
GROUP BY c.category_id;

-- Best Selling Category
SELECT c.category_name,
       SUM(oi.quantity) AS total_quantity_sold
FROM categories c
INNER JOIN products p
ON c.category_id=p.category_id
INNER JOIN order_items oi
ON p.product_id=oi.product_id
GROUP BY c.category_id,c.category_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- Best Rated Brand
SELECT brand,
       AVG(rating) AS average_rating
FROM reviews r
INNER JOIN products p
ON r.product_id=p.product_id
GROUP BY brand
ORDER BY average_rating DESC
LIMIT 1;

-- Monthly Revenue
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS total_amount
FROM orders
GROUP BY MONTH(order_date);

-- Monthly Orders
SELECT MONTH(order_date) AS month,
       COUNT(*) AS total_orders
FROM orders
GROUP BY MONTH(order_date);

-- Active vs Inactive Users
SELECT status,
       COUNT(*) AS total_users
FROM users
GROUP BY status;

-- Today's Sales
SELECT SUM(total_amount) AS today_sales
FROM orders
WHERE order_date=CURRENT_DATE();

-- Top 3 Revenue Generating Products
SELECT product_name,
       SUM(oi.price*oi.quantity) AS total_revenue
FROM products p
INNER JOIN order_items oi
ON p.product_id=oi.product_id
GROUP BY p.product_id
ORDER BY total_revenue DESC
LIMIT 3;

-- Pending Orders
SELECT first_name,
       order_status
FROM orders o
INNER JOIN users u
ON u.user_id=o.user_id
WHERE order_status='pending';

-- Cancelled Orders
SELECT first_name,
       order_status
FROM orders o
INNER JOIN users u
ON u.user_id=o.user_id
WHERE order_status='cancelled';

-- Total Stock by Category
SELECT category_name,
       SUM(stock_quantity) AS total_stock
FROM categories c
INNER JOIN products p
ON p.category_id=c.category_id
GROUP BY c.category_id;

-- Inventory Worth by Category
SELECT category_name,
       SUM(stock_quantity*price) AS inventory_worth
FROM products p
INNER JOIN categories c
ON c.category_id=p.category_id
GROUP BY c.category_id;