USE ecommerce_db;

-- ============================================
-- VIEWS
-- ============================================

-- Customer Summary View

CREATE VIEW customer_summary AS
SELECT
    u.user_id,
    u.first_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spend,
    MAX(o.order_date) AS last_order_date
FROM users u
INNER JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id;

SELECT * FROM customer_summary;


-- Product Summary View

CREATE VIEW product_summary AS
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id;

SELECT * FROM product_summary;


-- Category Summary View

CREATE VIEW category_summary AS
SELECT
    c.category_id,
    c.category_name,
    COUNT(p.product_id) AS total_products,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.subtotal) AS total_revenue
FROM categories c
INNER JOIN products p
ON c.category_id = p.category_id
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY c.category_id;

SELECT * FROM category_summary;


-- ============================================
-- CTE (Common Table Expressions)
-- ============================================

-- Top 5 Customers

WITH top_customers AS
(
    SELECT
        u.first_name,
        SUM(o.total_amount) AS total_spend
    FROM users u
    INNER JOIN orders o
    ON u.user_id = o.user_id
    GROUP BY u.user_id
    ORDER BY total_spend DESC
    LIMIT 5
)
SELECT *
FROM top_customers;


-- Product Analysis

WITH product_analysis AS
(
    SELECT
        p.product_name,
        SUM(oi.subtotal) AS total_revenue
    FROM products p
    INNER JOIN order_items oi
    ON p.product_id = oi.product_id
    GROUP BY p.product_id
)
SELECT *
FROM product_analysis;


-- Monthly Sales

WITH monthly_sales AS
(
    SELECT
        MONTH(order_date) AS month_number,
        SUM(total_amount) AS total_sales
    FROM orders
    GROUP BY MONTH(order_date)
)
SELECT *
FROM monthly_sales;