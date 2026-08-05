USE ecommerce_db;

-- ============================================
-- AGGREGATE FUNCTION QUERIES
-- ============================================

-- Total products in each category
SELECT category_name,
       COUNT(product_id) AS total_products
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
GROUP BY category_name;

-- Total products by brand
SELECT brand,
       COUNT(*) AS total_products
FROM products
GROUP BY brand;

-- Total orders by each customer
SELECT first_name,
       COUNT(order_id) AS total_orders
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id;

-- Total quantity sold of each product
SELECT product_name,
       SUM(quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY product_name;

-- Total quantity in each order
SELECT order_id,
       SUM(quantity) AS total_quantity
FROM order_items
GROUP BY order_id;

-- Average product price by category
SELECT category_name,
       AVG(price) AS average_price
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
GROUP BY category_name;

-- Highest stock product
SELECT product_name,
       stock_quantity
FROM products
ORDER BY stock_quantity DESC
LIMIT 1;

-- Lowest stock product
SELECT product_name,
       stock_quantity
FROM products
ORDER BY stock_quantity ASC
LIMIT 1;

-- Total inventory value
SELECT SUM(stock_quantity * price) AS inventory_value
FROM products;

-- Average order amount
SELECT AVG(total_amount) AS average_order_amount
FROM orders;

-- Maximum order amount
SELECT MAX(total_amount) AS maximum_order_amount
FROM orders;

-- Minimum order amount
SELECT MIN(total_amount) AS minimum_order_amount
FROM orders;

-- Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM orders
WHERE payment_status = 'paid';

-- Orders by payment method
SELECT payment_method,
       COUNT(order_id) AS total_orders
FROM payments
GROUP BY payment_method;

-- Orders by payment status
SELECT payment_status,
       COUNT(order_id) AS total_orders
FROM payments
GROUP BY payment_status;

-- Orders by order status
SELECT order_status,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status;

-- Average rating
SELECT AVG(rating) AS average_rating
FROM reviews;

-- Average rating by category
SELECT category_name,
       AVG(rating) AS average_rating
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
INNER JOIN reviews r
ON p.product_id = r.product_id
GROUP BY category_name;

-- Average product price by brand
SELECT brand,
       AVG(price) AS average_price
FROM products
GROUP BY brand;

-- Users by gender
SELECT gender,
       COUNT(*) AS total_users
FROM users
GROUP BY gender;