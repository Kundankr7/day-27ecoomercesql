CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- Product Table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- Customer Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Products
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop', 'Electronics', 65000, 10),
('Smartphone', 'Electronics', 30000, 25),
('Shoes', 'Fashion', 2500, 40),
('Watch', 'Accessories', 1500, 30),
('Backpack', 'Bags', 1200, 20);

-- Customers
INSERT INTO customers (name, email, city) VALUES
('Kundan Kumar', 'kundan@gmail.com', 'Patna'),
('Riya Sharma', 'riya@gmail.com', 'Delhi'),
('Aman Gupta', 'aman@gmail.com', 'Mumbai'),
('Neha Singh', 'neha@gmail.com', 'Kolkata');

-- Orders
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
(1, 1, 1, '2023-10-01'),
(2, 3, 2, '2023-10-03'),
(3, 2, 1, '2023-10-05'),
(1, 5, 1, '2023-10-06'),
(4, 4, 3, '2023-10-07');

SELECT * FROM orders;

SELECT o.order_id, c.name AS customer_name, p.product_name, o.quantity, p.price, 
(o.quantity * p.price) AS total_amount, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT * FROM products WHERE category = 'Electronics';

SELECT * FROM products ORDER BY price DESC;

SELECT * FROM products WHERE product_name LIKE '%phone%';

SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category;

SELECT p.product_name, SUM(o.quantity) AS total_sold, SUM(o.quantity * p.price) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

UPDATE products
SET stock = stock - 2
WHERE product_id = 3;

DELETE FROM customers
WHERE city = 'Kolkata';

SELECT p.product_name, SUM(o.quantity) AS sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY sold DESC
LIMIT 3;


SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.order_id) > 1;


