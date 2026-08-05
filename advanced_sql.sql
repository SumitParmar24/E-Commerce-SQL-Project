USE ecommerce_db;

-- ============================================
-- ADVANCED SQL QUERIES
-- ============================================

-- Top 3 Best Selling Products
SELECT product_name,
       SUM(oi.subtotal) AS total_sales
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_sales DESC
LIMIT 3;

-- Customer Revenue Ranking
SELECT first_name,
       SUM(total_amount) AS total_spend,
       RANK() OVER(ORDER BY SUM(total_amount) DESC) AS revenue_rank
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY o.user_id;

-- Customer Revenue Dense Ranking
SELECT first_name,
       SUM(total_amount) AS total_spend,
       DENSE_RANK() OVER(ORDER BY SUM(total_amount) DESC) AS revenue_rank
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY o.user_id;

-- Running Total of Sales
SELECT order_id,
       total_amount,
       SUM(total_amount)
       OVER(ORDER BY order_id) AS running_total
FROM orders;

-- Monthly Running Sales
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS monthly_sales,
       SUM(SUM(total_amount))
       OVER(ORDER BY MONTH(order_date)) AS cumulative_sales
FROM orders
GROUP BY MONTH(order_date);

-- Previous Order Comparison
SELECT order_id,
       order_date,
       total_amount,
       LAG(total_amount)
       OVER(ORDER BY order_date) AS previous_amount,
       total_amount -
       LAG(total_amount)
       OVER(ORDER BY order_date) AS difference
FROM orders;

-- Product Ranking inside each Category
SELECT c.category_name,
       p.product_name,
       SUM(oi.subtotal) AS total_revenue,

       RANK() OVER(
       PARTITION BY c.category_name
       ORDER BY SUM(oi.subtotal) DESC
       ) AS product_rank

FROM products p
INNER JOIN order_items oi
ON oi.product_id = p.product_id
INNER JOIN categories c
ON c.category_id = p.category_id

GROUP BY
c.category_name,
p.product_id,
p.product_name;

-- Customer Orders List
SELECT first_name,
       GROUP_CONCAT(order_id) AS orders
FROM users u
INNER JOIN orders o
ON o.user_id = u.user_id
GROUP BY u.user_id;

-- Second Highest Order Amount
SELECT order_id,
       total_amount
FROM orders
ORDER BY total_amount DESC
LIMIT 1,1;

-- Duplicate Email Check
SELECT email,
       COUNT(*) AS duplicate_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- Orders by Customer
SELECT first_name,
       GROUP_CONCAT(order_id) AS orders
FROM users u
INNER JOIN orders o
ON o.user_id = u.user_id
GROUP BY u.user_id;

-- Product Sales Summary
SELECT product_name,
       SUM(oi.subtotal) AS total_sales
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id;