INSERT INTO customers (first_name,last_name,email,phone,city,country,is_active) VALUES
('Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Patna', 'India', DEFAULT),
('Priya', 'Verma', 'priya.verma@gmail.com', '9876543211', 'Delhi', 'India', TRUE),
('Amit', 'Kumar', 'amit.kumar@gmail.com', '9876543212', 'Mumbai', 'India', FALSE),
('Sneha', 'Singh', 'sneha.singh@gmail.com', '9876543213', 'Bengaluru', 'India', TRUE),
('Rohan', 'Gupta', 'rohan.gupta@gmail.com', '9876543214', 'Kolkata', 'India', FALSE);

--wrong query because * returns 8 column and insertion has 7 columns so mismatch
INSERT INTO customers (first_name,last_name,email,phone,city,country,is_active) SELECT * FROM customers WHERE customer_id = 1 ON DUPLICATE KEY UPDATE city='Patna';

-- now runs as same column number and aliases to avoid issue
INSERT INTO customers (customer_id,first_name,last_name,email,phone,city,country,is_active) SELECT src.customer_id, src.first_name, src.last_name, src.email, src.phone, src.city, src.country, src.is_active FROM customers AS src WHERE src.customer_id = 1 ON DUPLICATE KEY UPDATE city = 'Patna';

--updation run for city 
INSERT INTO  customers (customer_id,first_name,last_name,email,phone,city,country,is_active) VALUES (1,'Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Patna', 'India', DEFAULT) ON DUPLICATE KEY UPDATE city='Darbhanga';

--updation run for city even other details are different except pk
INSERT INTO  customers (customer_id,first_name,last_name,email,phone,city,country,is_active) VALUES (1,'Rohan', 'Gupta', 'rohan.gupta@gmail.com', '9876543214', 'Kolkata', 'India', FALSE) ON DUPLICATE KEY UPDATE city='Darbhanga';

--updation even pk is different but email is duplicate so updation
INSERT INTO  customers (customer_id,first_name,last_name,email,phone,city,country,is_active) VALUES (6,'Rohan', 'Gupta', 'rohan.gupta@gmail.com', '9876543214', 'Kolkata', 'India', FALSE) ON DUPLICATE KEY UPDATE city='Asansol';

--nothing like pk or unqiue constraint is duplicate even other are duplicate so update
INSERT INTO  customers (customer_id,first_name,last_name,email,phone,city,country,is_active) VALUES (6,'Rohan', 'Gupta', '2rohan.gupta@gmail.com', '9876543214', 'Kolkata', 'India', FALSE) ON DUPLICATE KEY UPDATE city='Asansol';

INSERT INTO categories (category_name, parent_category_id)
VALUES
('Electronics', NULL),
('Mobiles', 1),
('Laptops', 1),
('Clothing', NULL),
('Men Clothing', 4),
('Women Clothing', 4),
('Footwear', NULL),
('Sports Shoes', 7),
('Books', NULL),
('Programming Books', 9);

INSERT INTO products (product_name, category_id, price, stock_quantity, created_at)
VALUES
('iPhone 15', 2, 69999.00, 25, NOW()),
('Samsung Galaxy S24', 2, 64999.00, 30, '2026-12-02 11:00:00'),
('HP Pavilion Laptop', 3, 58999.00, 15, '2026-12-03 12:15:00'),
('Men Casual T-Shirt', 5, 799.00, 100, '2026-12-04 09:00:00'),
('Women Denim Jeans', 6, 1499.00, 60, '2026-12-05 14:30:00'),
('Nike Sports Shoes', 8, 4999.00, 40, '2026-12-06 16:00:00'),
('Clean Code', 10, 599.00, 50, '2026-12-07 13:00:00'),
('Dell Inspiron Laptop', 3, 72999.00, 10, '2026-12-08 15:45:00');

INSERT INTO orders (customer_id, order_date, status, total_amount)
VALUES
(1, '2026-12-01 10:30:00', 'pending', 1599.00),
(2, '2026-12-02 11:45:00', 'shipped', 45999.00),
(3, '2026-12-03 09:15:00', 'delivered', 69999.00),
(4, '2026-12-04 14:20:00', 'canceled', 2499.00),
(5, '2026-12-05 16:00:00', 'pending', 8999.00),
(1, '2026-12-06 12:30:00', 'delivered', 3299.00),
(2, '2026-12-07 13:45:00', 'shipped', 58999.00),
(3, '2026-12-08 15:10:00', 'pending', 1299.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 4, 2, 799.00),
(1, 7, 1, 599.00),
(2, 6, 2, 4999.00),
(2, 5, 1, 1499.00),
(3, 1, 1, 69999.00),
(4, 4, 3, 799.00),
(5, 8, 1, 72999.00),
(6, 7, 2, 599.00),
(7, 3, 1, 58999.00),
(8, 5, 1, 1499.00);

INSERT INTO payments (order_id, payment_date, payment_method, amount)
VALUES
(1, '2026-12-01 10:35:00', 'upi', 1599.00),
(2, '2026-12-02 11:50:00', 'card', 45999.00),
(3, '2026-12-03 09:20:00', 'netbanking', 69999.00),
(4, '2026-12-04 14:25:00', 'cod', 2499.00),
(5, '2026-12-05 16:05:00', 'upi', 8999.00),
(6, '2026-12-06 12:35:00', 'card', 3299.00),
(7, '2026-12-07 13:50:00', 'netbanking', 58999.00),
(8, '2026-12-08 15:15:00', 'cod', 1299.00);

INSERT INTO reviews (product_id, customer_id, rating, comment, review_date)
VALUES
(1, 1, 5, 'Excellent smartphone with amazing camera quality.', '2026-12-10 10:30:00'),
(2, 2, 4, 'Good performance and battery life.', '2026-12-11 11:45:00'),
(3, 3, 5, 'Fast laptop with excellent build quality.', '2026-12-12 09:15:00'),
(4, 4, 3, 'Average quality but comfortable to wear.', '2026-12-13 14:20:00'),
(5, 5, 4, 'Good fitting and comfortable material.', '2026-12-14 16:00:00'),
(6, 1, 5, 'Very comfortable shoes for daily running.', '2026-12-15 12:30:00'),
(7, 2, 4, 'A must-read book for software developers.', '2026-12-16 13:45:00'),
(8, 3, 4, 'Good laptop with decent performance.', '2026-12-17 15:10:00'),
(1, 4, 4, 'Great phone but slightly expensive.', '2026-12-18 17:00:00'),
(6, 5, 3, 'Comfortable but expected better durability.', '2026-12-19 18:30:00');