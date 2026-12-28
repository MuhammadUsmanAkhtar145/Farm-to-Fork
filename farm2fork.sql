CREATE DATABASE IF NOT EXISTS farm2fork CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE farm2fork;

CREATE TABLE IF NOT EXISTS users (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(80) NOT NULL,
 email VARCHAR(190) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL,
 role ENUM('customer','farmer','admin') NOT NULL DEFAULT 'customer',
 phone VARCHAR(30) NULL,
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS products (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 farmer_id INT UNSIGNED NOT NULL,
 name VARCHAR(100) NOT NULL,
 description VARCHAR(500) NULL,
 category ENUM('Vegetables','Fruits','Grains','Dairy','Herbs','Other') NOT NULL DEFAULT 'Other',
 price DECIMAL(10,2) NOT NULL,
 unit ENUM('kg','dozen','piece','bunch','litre','bag') NOT NULL DEFAULT 'kg',
 stock INT UNSIGNED NOT NULL DEFAULT 0,
 status ENUM('active','inactive') NOT NULL DEFAULT 'active',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_products_farmer FOREIGN KEY (farmer_id) REFERENCES users(id) ON DELETE CASCADE,
 INDEX idx_products_status_category(status,category)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS orders (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 customer_id INT UNSIGNED NOT NULL,
 total DECIMAL(10,2) NOT NULL,
 delivery_address VARCHAR(500) NOT NULL,
 phone VARCHAR(30) NOT NULL,
 status ENUM('processing','completed','cancelled') NOT NULL DEFAULT 'processing',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS order_items (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_id INT UNSIGNED NOT NULL,
 product_id INT UNSIGNED NOT NULL,
 farmer_id INT UNSIGNED NOT NULL,
 quantity INT UNSIGNED NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
 CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(id),
 CONSTRAINT fk_items_farmer FOREIGN KEY (farmer_id) REFERENCES users(id),
 INDEX idx_items_farmer(farmer_id)
) ENGINE=InnoDB;

-- Optional sample listings: first register a farmer, then add products from the farmer dashboard.
-- For the admin account, register a normal account first and run:
-- UPDATE users SET role='admin' WHERE email='your-admin-email@example.com';
