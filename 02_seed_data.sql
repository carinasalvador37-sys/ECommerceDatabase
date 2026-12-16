
-- ==========================================
-- 02_seed_data.sql
-- Inserts sample data into the database.
-- Run after 01_schema.sql.
-- ==========================================

USE ecommerce_db;


-- 1. Customers
INSERT INTO customers
(first_name, last_name, email, phone, city)
VALUES
('Maria', 'Santos', 'maria.santos@example.com', '09171234567', 'Tarlac City'),
('Juan', 'Dela Cruz', 'juan.delacruz@example.com', '09181234567', 'Quezon City'),
('Ana', 'Reyes', 'ana.reyes@example.com', '09191234567', 'Cebu City'),
('Carlos', 'Garcia', 'carlos.garcia@example.com', '09201234567', 'Davao City'),
('Liza', 'Mendoza', 'liza.mendoza@example.com', '09211234567', 'Baguio City');


-- 2. Categories
INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Books'),
('Home & Kitchen'),
('Fashion');


-- 3. Products
INSERT INTO products
(category_id, product_name, price, stock)
VALUES
(1, 'Wireless Mouse', 899.00, 100),
(1, 'Mechanical Keyboard', 2499.00, 60),
(1, 'Bluetooth Headphones', 3499.00, 40),
(2, 'SQL Fundamentals', 850.00, 50),
(2, 'Python Crash Course', 1200.00, 45),
(3, 'Rice Cooker', 1899.00, 30),
(3, 'Electric Kettle', 999.00, 35),
(4, 'Cotton T-Shirt', 399.00, 200),
(4, 'Running Shoes', 2999.00, 25),
(3, 'Desk Lamp', 749.00, 0);


-- 4. Orders
INSERT INTO orders
(customer_id, order_date, status)
VALUES
(1, '2026-09-05', 'Delivered'),
(2, '2026-09-18', 'Delivered'),
(1, '2026-10-02', 'Shipped'),
(3, '2026-10-12', 'Paid'),
(4, '2026-10-25', 'Pending'),
(2, '2026-11-03', 'Delivered');


-- 5. Order Items
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 899.00),
(1, 4, 2, 850.00),
(2, 3, 1, 3499.00),
(2, 5, 1, 1200.00),
(3, 2, 1, 2499.00),
(4, 1, 2, 899.00),
(4, 8, 1, 399.00),
(5, 9, 1, 2999.00),
(5, 8, 3, 399.00),
(6, 6, 1, 1899.00),
(6, 7, 2, 999.00);


-- 6. Payments
INSERT INTO payments
(order_id, amount, payment_method, payment_date)
VALUES
(1, 2599.00, 'GCash', '2026-09-05'),
(2, 4699.00, 'Credit Card', '2026-09-18'),
(3, 2499.00, 'Bank Transfer', '2026-10-02'),
(4, 2197.00, 'GCash', '2026-10-12'),
(6, 3897.00, 'Cash on Delivery', '2026-11-06');
