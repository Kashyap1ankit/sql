SHOW DATABASES;
USE test;
SHOW TABLES;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(25) UNIQUE NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(20),
    country VARCHAR(10),
    signup_date DATE DEFAULT(CURRENT_DATE),
    is_active BOOLEAN DEFAULT TRUE
);

ALTER TABLE customers 
ADD CONSTRAINT fk_order_customer FOREIGN KEY(orders) REFERENCES orders(order_id) ON DELETE CASCADE;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50),
    parent_category_id INT,
    CONSTRAINT fk_parent_category_id FOREIGN KEY(parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    category_id INT REFERENCES categories(category_id)  ON DELETE CASCADE,
    price DECIMAL(10,2),
    stock_quantity INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products
ADD CONSTRAINT fk_product_category_id FOREIGN KEY(category_id) REFERENCES categories(category_id)  ON DELETE CASCADE;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT REFERENCES customers(customer_id)  ON DELETE CASCADE,
    order_date DATETIME,
    status ENUM('pending', 'shipped', 'delivered', 'canceled'),
    total_amount DECIMAL(10,2)
);

ALTER TABLE orders
ADD CONSTRAINT fk_customer_order_id FOREIGN KEY(customer_id) REFERENCES customers(customer_id)  ON DELETE CASCADE;

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT REFERENCES orders(order_id)  ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id)  ON DELETE RESTRICT,
    quantity INT,
    unit_price DECIMAL(10,2)
);

ALTER TABLE order_items 
ADD CONSTRAINT fk_order_items_order_id FOREIGN KEY(order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
ADD CONSTRAINT fk_order_items_product_id FOREIGN KEY(product_id) REFERENCES products(product_id) ON DELETE CASCADE;

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT REFERENCES orders(order_id)  ON DELETE CASCADE,
    payment_date DATETIME,
    payment_method ENUM('card','upi','cod','netbanking'),
    amount DECIMAL(10,2)
);

ALTER TABLE payments 
ADD CONSTRAINT fk_payments_order_id FOREIGN KEY(order_id) REFERENCES orders(order_id) ON DELETE CASCADE;

CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT REFERENCES products(product_id)  ON DELETE CASCADE,
    customer_id INT REFERENCES customers(customer_id)  ON DELETE CASCADE,
    rating TINYINT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATE
);

ALTER TABLE reviews
ADD CONSTRAINT fk_reviews_product_id FOREIGN KEY(product_id) REFERENCES products(product_id)  ON DELETE CASCADE,
ADD CONSTRAINT fk_reviews_customer_id FOREIGN KEY(customer_id) REFERENCES customers(customer_id)  ON DELETE CASCADE;

ALTER TABLE customers
MODIFY COLUMN is_active BOOLEAN DEFAULT TRUE AFTER country;

SELECT * FROM customers;
SELECT * FROM categories;
SELECT * FROM reviews;
SELECT * FROM payments;
SELECT * FROM order_items;
SELECT * FROM products;
SELECT * FROM orders;

-- ALTERING TABLE

ALTER TABLE customers 
ADD COLUMN orders INT ;

ALTER TABLE customers
MODIFY COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE customers
DROP FOREIGN KEY fk_order_customer, 
DROP COLUMN orders;




