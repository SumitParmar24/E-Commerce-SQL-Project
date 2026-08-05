USE ecommerce_db;

-- ============================================
-- BASIC SELECT QUERIES
-- ============================================

SELECT * FROM users;

SELECT * FROM users
WHERE status = 'active';

SELECT * FROM products;

SELECT * FROM products
WHERE status = 'available';

SELECT * FROM categories;

SELECT * FROM coupons;

SELECT * FROM reviews;

-- ============================================
-- FILTER QUERIES
-- ============================================

SELECT * FROM products
WHERE price > 5000;

SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;

SELECT * FROM products
WHERE brand = 'Sony';

SELECT * FROM products
WHERE status = 'out_of_stock';

SELECT * FROM orders
WHERE order_status = 'pending';

SELECT * FROM orders
WHERE order_status = 'delivered';

SELECT * FROM orders
WHERE payment_status = 'failed';

SELECT * FROM coupons
WHERE status = 'expired';

-- ============================================
-- ORDER BY QUERIES
-- ============================================

SELECT * FROM products
ORDER BY price;

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM users
ORDER BY created_at DESC
LIMIT 1;

SELECT * FROM products
ORDER BY price DESC
LIMIT 1;

SELECT * FROM products
ORDER BY price
LIMIT 1;

SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 1;

-- ============================================
-- COUNT QUERIES
-- ============================================

SELECT COUNT(*) AS total_users
FROM users;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_categories
FROM categories;

SELECT COUNT(*) AS total_orders
FROM orders;