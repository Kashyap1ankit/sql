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

REPLACE INTO customers (customer_id,first_name,email) VALUES (1,'Ankit','ankit@gmail.com');
INSERT IGNORE INTO customers (customer_id,first_name,email) VALUES
 (1,'ankit','a@gmail.com'),
 (7,'test','test@gmail.com');

 UPDATE customers
 SET last_name = 'kashyap',phone = '9871234569' , city ='patna',country ='india'
 WHERE customer_id =1;

 DELETE FROM customers
 WHERE customer_id =7;

DELETE FROM orders;

ALTER TABLE orders AUTO_INCREMENT = 1;
ALTER TABLE order_items AUTO_INCREMENT = 1;
ALTER TABLE payments AUTO_INCREMENT = 1;
ALTER TABLE reviews AUTO_INCREMENT = 1;

SELECT customer_id,SUM(total_amount)
FROM orders
GROUP BY customer_id;

-- Find all customers who:
-- - Live in Patna or Delhi.
-- - Have at least one order with status delivered.
-- - Have an email address ending with gmail.com.
-- Display customer ID, full name, email and city. Avoid duplicate customers.

SELECT c.customer_id,c.first_name,c.last_name,c.email, c.city FROM customers c WHERE city IN ('patna','Delhi') AND c.email LIKE '%gmail.com' AND EXISTS (
    SELECT 1 FROM orders o where o.customer_id = c.customer_id AND o.status = 'delivered'
);

-- Find products that:
-- - Have a price greater than the average price of all products.
-- - Have stock quantity between 10 and 50 (inclusive).
-- - Belong to either the Electronics or Books category.
-- Display product name, price, stock quantity and category name. Sort by price from highest to lowest.

SELECT p.product_name, p.price , p.stock_quantity, p.category_id FROM products p WHERE p.price > (SELECT AVG(price) FROM products) AND p.stock_quantity BETWEEN 9 AND 51 AND EXISTS (
    SELECT 1 FROM categories c  WHERE c.category_id = p.category_id AND c.category_name IN ('Electronics','Mobiles')
) ORDER BY price ASC;

-- Find customers who have placed at least one order but have never submitted a review.
-- Display customer ID, full name and city.


--this is wrong as it Find customers who have purchased at least one product that they haven't reviewed but we wan't that every product bought by him needs to be unreviewed
SELECT c.customer_id , c.first_name , c.last_name, c.city FROM customers c WHERE EXISTS (SELECT 1 FROM orders o INNER JOIN order_items oi on o.order_id = oi.order_id WHERE o.customer_id = c.customer_id AND NOT EXISTS ( SELECT 1 FROM reviews r WHERE r.product_id = oi.product_id AND r.customer_id = c.customer_id ) ) ;

--right query
SELECT c.customer_id , c.first_name , c.last_name, c.city FROM customers c WHERE EXISTS (SELECT 1 FROM orders o INNER JOIN order_items oi on o.order_id = oi.order_id WHERE o.customer_id = c.customer_id ) AND NOT EXISTS (
    SELECT 1 FROM orders o INNER JOIN order_items oi ON o.order_id = oi.order_id  INNER JOIN reviews r ON r.product_id = oi.product_id AND r.customer_id = c.customer_id 
);

-- Calculate the following for the entire orders table:
-- - Total number of orders.
-- - Total order amount.
-- - Average order amount.
-- - Highest order amount.
-- - Lowest order amount.
-- - Number of pending, shipped, delivered and canceled orders.

SELECT
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_order_amount,
    AVG(total_amount) AS average_order_amount,
    MAX(total_amount) AS highest_order_amount,
    MIN(total_amount) AS lowest_order_amount,

    SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) AS pending_orders,
    SUM(CASE WHEN status = 'shipped' THEN 1 ELSE 0 END) AS shipped_orders,
    SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN status = 'canceled' THEN 1 ELSE 0 END) AS canceled_orders

FROM orders;

-- Calculate the following for every customer:
-- - Total number of orders.
-- - Total amount spent according to their orders.
-- - Average order value.
-- - Highest order amount.
-- Include customers who have never placed an order.

-- Display customer name and email alongside these metrics.

SELECT c.customer_id,c.first_name,c.last_name,c.email , COUNT(o.order_id),SUM(o.total_amount),AVG(o.total_amount),MAX(o.total_amount) FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.email ;

-- Q7. Product, sales and category performance report
-- Hard
--  Multiple concepts


-- Build a product performance report using products, categories, order_items, and reviews.

-- Your report should display:
-- 1. Product ID, product name and category name.
-- 2. Total quantity sold.
-- 3. Total revenue generated (quantity * unit_price).
-- 4. Number of distinct orders in which the product was sold.
-- 5. Number of reviews received.
-- 6. Average, minimum and maximum review rating.
-- 7. Category's total stock quantity.
-- Additional requirements:
-- - Include only products that have been sold and reviewed.
-- - Display products satisfying at least one of these conditions:
--   - Total quantity sold is greater than 2, revenue is greater than ₹5,000 and average rating is at least 4.
--   - At least 2 reviews, average rating greater than 3.5 and sold in at least 2 distinct orders.
-- - Sort by total revenue in descending order.
-- Important: Joining order_items and reviews directly can multiply rows and inflate your aggregates. Make sure your calculations are accurate.



SELECT p.product_id , p.product_name, p.category_id,c.category_name , oi.total_quantity_sold, oi.total_revenue , oi.no_of_orders_in, p.stock_quantity AS total_stock, r.total_review, r.avg_rating,r.min_rating,r.max_rating  FROM products p 
INNER JOIN (
    SELECT product_id, SUM(quantity) as total_quantity_sold,SUM(quantity*unit_price) as total_revenue , COUNT(DISTINCT order_id) as no_of_orders_in FROM order_items GROUP BY product_id
) oi ON p.product_id = oi.product_id
 INNER JOIN categories c ON p.category_id = c.category_id
  INNER JOIN (
    SELECT product_id, COUNT(DISTINCT review_id) as total_review, AVG(rating) as avg_rating, MAX(rating) as max_rating,MIN(rating) as min_rating FROM reviews GROUP BY product_id
  ) r ON r.product_id = p.product_id 
  GROUP BY p.product_id 
  HAVING (total_quantity_sold>=2 AND total_revenue>5000 AND avg_rating> 4) OR (total_review >1 AND avg_rating >= 3.5 AND no_of_orders_in >= 1  ) 
  ORDER BY total_revenue DESC;


 