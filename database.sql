-- ============================================
-- DATABASE : Ecommerce Management System
-- FILE     : 01_Database_Schema.sql
-- ============================================

CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- ============================================
-- TABLE : USERS
-- ============================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20),
    email VARCHAR(50) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    password_hash VARCHAR(300) NOT NULL,
    gender ENUM('male','female','other') NOT NULL,
    date_of_birth DATE,
    created_at DATE DEFAULT (CURRENT_DATE),
    status ENUM('active','inactive') DEFAULT 'active'
);

-- ============================================
-- TABLE : CATEGORIES
-- ============================================

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(250),
    created_at DATE DEFAULT (CURRENT_DATE),
    status ENUM('active','inactive') DEFAULT 'active'
);

-- ============================================
-- TABLE : PRODUCTS
-- ============================================

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    description VARCHAR(250),
    price DECIMAL(10,2) NOT NULL CHECK(price > 0),
    stock_quantity INT DEFAULT 0 CHECK(stock_quantity >= 0),
    created_at DATE DEFAULT (CURRENT_DATE),
    status ENUM('available','out_of_stock','discontinued') DEFAULT 'available',

    FOREIGN KEY(category_id)
    REFERENCES categories(category_id)
);

-- ============================================
-- TABLE : ORDERS
-- ============================================

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,

    order_date DATE DEFAULT (CURRENT_DATE),
    total_amount DECIMAL(10,2) NOT NULL CHECK(total_amount >= 0),

    order_status ENUM(
        'pending',
        'processing',
        'shipped',
        'delivered',
        'cancelled'
    ) DEFAULT 'pending',

    payment_status ENUM(
        'pending',
        'paid',
        'failed',
        'refunded'
    ) DEFAULT 'pending',

    shipping_address VARCHAR(200) NOT NULL,

    FOREIGN KEY(user_id)
    REFERENCES users(user_id)
);

-- ============================================
-- TABLE : ORDER_ITEMS
-- ============================================

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT NOT NULL,
    product_id INT NOT NULL,

    quantity INT NOT NULL CHECK(quantity > 0),
    price DECIMAL(10,2) NOT NULL CHECK(price > 0),

    subtotal DECIMAL(10,2)
    GENERATED ALWAYS AS(quantity * price) STORED,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

-- ============================================
-- TABLE : PAYMENTS
-- ============================================

CREATE TABLE payments (

    payment_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT UNIQUE NOT NULL,

    payment_method ENUM(
        'UPI',
        'Card',
        'NetBanking',
        'COD'
    ) NOT NULL,

    payment_date DATE DEFAULT (CURRENT_DATE),

    amount DECIMAL(10,2) NOT NULL CHECK(amount > 0),

    payment_status ENUM(
        'pending',
        'paid',
        'failed',
        'refunded'
    ) DEFAULT 'pending',

    transaction_id VARCHAR(100) UNIQUE,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)
);

-- ============================================
-- TABLE : SHIPMENTS
-- ============================================

CREATE TABLE shipments (

    shipment_id INT AUTO_INCREMENT PRIMARY KEY,

    order_id INT UNIQUE NOT NULL,

    courier_name VARCHAR(100) NOT NULL,

    tracking_number VARCHAR(100) UNIQUE NOT NULL,

    shipment_date DATE DEFAULT (CURRENT_DATE),

    delivery_date DATE
    CHECK(delivery_date IS NULL
       OR delivery_date >= shipment_date),

    shipment_status ENUM(
        'pending',
        'packed',
        'shipped',
        'out_for_delivery',
        'delivered',
        'returned',
        'cancelled'
    ) DEFAULT 'pending',

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)
);

-- ============================================
-- TABLE : CART
-- ============================================

CREATE TABLE cart (

    cart_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT DEFAULT 1 CHECK(quantity > 0),

    added_at DATE DEFAULT (CURRENT_DATE),

    UNIQUE(user_id,product_id),

    FOREIGN KEY(user_id)
    REFERENCES users(user_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

-- ============================================
-- TABLE : REVIEWS
-- ============================================

CREATE TABLE reviews (

    review_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,

    product_id INT NOT NULL,

    rating TINYINT
    CHECK(rating BETWEEN 1 AND 5),

    review_text VARCHAR(200),

    review_date DATE DEFAULT (CURRENT_DATE),

    UNIQUE(user_id,product_id),

    FOREIGN KEY(user_id)
    REFERENCES users(user_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

-- ============================================
-- TABLE : COUPONS
-- ============================================

CREATE TABLE coupons (

    coupon_id INT AUTO_INCREMENT PRIMARY KEY,

    coupon_code VARCHAR(50) UNIQUE NOT NULL,

    discount_percentage DECIMAL(5,2)
    CHECK(discount_percentage BETWEEN 1 AND 100),

    expiry_date DATE NOT NULL,

    minimum_order_amount DECIMAL(10,2)
    DEFAULT 0
    CHECK(minimum_order_amount >= 0),

    status ENUM(
        'active',
        'disabled',
        'expired'
    ) DEFAULT 'active',

    created_at DATE DEFAULT (CURRENT_DATE)
);