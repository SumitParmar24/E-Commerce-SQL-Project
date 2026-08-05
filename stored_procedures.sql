USE ecommerce_db;

-- ============================================
-- STORED PROCEDURES
-- ============================================

-- ============================================
-- Procedure : Add New Order
-- ============================================

DELIMITER //

CREATE PROCEDURE addorders
(
    IN p_order_id INT,
    IN p_user_id INT,
    IN p_order_date DATE,
    IN p_total_amount DECIMAL(10,2),
    IN p_order_status VARCHAR(50),
    IN p_payment_status VARCHAR(50),
    IN p_shipping_address VARCHAR(200)
)

BEGIN

INSERT INTO orders
(
order_id,
user_id,
order_date,
total_amount,
order_status,
payment_status,
shipping_address
)

VALUES
(
p_order_id,
p_user_id,
p_order_date,
p_total_amount,
p_order_status,
p_payment_status,
p_shipping_address
);

END //

DELIMITER ;

-- Execute Procedure

CALL addorders
(
31,
3,
'2026-07-31',
1200,
'pending',
'paid',
'Indore MP'
);

-- ============================================
-- Procedure : Update Product Stock
-- ============================================

DELIMITER //

CREATE PROCEDURE updatestock
(
    IN p_prod_id INT,
    IN p_up_stock INT
)

BEGIN

UPDATE products
SET stock_quantity = p_up_stock
WHERE product_id = p_prod_id;

END //

DELIMITER ;

-- Execute Procedure

CALL updatestock
(
3,
30
);