USE ecommerce_db;

-- ============================================
-- JOIN QUERIES
-- ============================================

-- Customer Orders
SELECT first_name,
       GROUP_CONCAT(order_id) AS orders
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id;

-- Products in each Order
SELECT order_id,
       GROUP_CONCAT(product_name) AS products
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id
GROUP BY oi.order_id;

-- Product with Category
SELECT product_name,
       category_name
FROM products p
INNER JOIN categories c
ON p.category_id = c.category_id;

-- Products Purchased by each Customer
SELECT first_name,
       GROUP_CONCAT(product_name) AS products
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
INNER JOIN order_items oi
ON oi.order_id = o.order_id
INNER JOIN products p
ON oi.product_id = p.product_id
GROUP BY u.user_id;

-- All Payments
SELECT *
FROM payments;

-- All Shipments
SELECT *
FROM shipments;

-- Product Reviews
SELECT product_name,
       rating,
       review_text
FROM products p
INNER JOIN reviews r
ON p.product_id = r.product_id;

-- User Reviews
SELECT review_id,
       first_name,
       rating
FROM reviews r
INNER JOIN users u
ON r.user_id = u.user_id;

-- Customer Cart Items
SELECT first_name,
       GROUP_CONCAT(product_name) AS cart_products
FROM users u
INNER JOIN cart c
ON u.user_id = c.user_id
INNER JOIN products p
ON c.product_id = p.product_id
GROUP BY u.user_id;

-- Products by Category
SELECT category_name,
       GROUP_CONCAT(product_name) AS products
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
GROUP BY c.category_id;

-- Customer Payments
SELECT first_name,
       GROUP_CONCAT(o.order_id) AS orders,
       GROUP_CONCAT(amount) AS payment_amounts
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
LEFT JOIN payments p
ON p.order_id = o.order_id
GROUP BY u.user_id;

-- Shipment Status
SELECT first_name,
       GROUP_CONCAT(o.order_id) AS orders,
       GROUP_CONCAT(shipment_status) AS shipment_status
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
LEFT JOIN shipments s
ON s.order_id = o.order_id
GROUP BY u.user_id;

-- Products in every Order
SELECT o.order_id,
       GROUP_CONCAT(order_item_id) AS order_items,
       GROUP_CONCAT(product_name) AS products
FROM orders o
LEFT JOIN order_items oi
ON o.order_id = oi.order_id
LEFT JOIN products p
ON oi.product_id = p.product_id
GROUP BY o.order_id;

-- Product Rating Summary
SELECT product_name,
       category_name,
       GROUP_CONCAT(rating) AS ratings
FROM products p
LEFT JOIN categories c
ON p.category_id = c.category_id
LEFT JOIN reviews r
ON p.product_id = r.product_id
GROUP BY p.product_id;

-- Customer Cart Summary
SELECT first_name,
       GROUP_CONCAT(cart_id) AS carts,
       GROUP_CONCAT(product_name) AS products
FROM users u
INNER JOIN cart c
ON u.user_id = c.user_id
INNER JOIN products p
ON c.product_id = p.product_id
GROUP BY u.user_id;

-- Delivered Orders
SELECT first_name,
       GROUP_CONCAT(order_id) AS delivered_orders
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE order_status='delivered'
GROUP BY u.user_id;

-- Pending Orders
SELECT first_name,
       GROUP_CONCAT(order_id) AS pending_orders
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE order_status='pending'
GROUP BY u.user_id;

-- Failed Payments
SELECT first_name,
       GROUP_CONCAT(order_id) AS failed_orders
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE payment_status='failed'
GROUP BY u.user_id;

-- Shipped Orders with Tracking
SELECT u.first_name,
       o.order_id,
       s.tracking_number
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
INNER JOIN shipments s
ON o.order_id = s.order_id
WHERE s.shipment_status='shipped';

-- Products Never Sold
SELECT product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- Users Without Orders
SELECT first_name
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE o.user_id IS NULL;

-- Products Without Reviews
SELECT product_name
FROM products p
LEFT JOIN reviews r
ON p.product_id = r.product_id
WHERE r.product_id IS NULL;

-- Categories Without Products
SELECT category_name
FROM categories c
LEFT JOIN products p
ON c.category_id = p.category_id
WHERE p.category_id IS NULL;

-- Users Who Reviewed Products
SELECT first_name
FROM users u
INNER JOIN reviews r
ON u.user_id = r.user_id;

-- Top 3 Customers by Orders
SELECT first_name,
       COUNT(order_id) AS total_orders
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_orders DESC
LIMIT 3;

-- Top 3 Customers by Spending
SELECT first_name,
       SUM(total_amount) AS total_spending
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id
ORDER BY total_spending DESC
LIMIT 3;

-- Top 3 Highest Orders
SELECT order_id,
       total_amount
FROM orders
ORDER BY total_amount DESC
LIMIT 3;

-- Best Selling Product
SELECT product_name,
       SUM(oi.subtotal) AS total_sales
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_sales DESC
LIMIT 1;

-- Best Selling Category
SELECT category_name,
       SUM(oi.subtotal) AS total_sales
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
INNER JOIN order_items oi
ON oi.product_id = p.product_id
GROUP BY c.category_id
ORDER BY total_sales DESC
LIMIT 1;