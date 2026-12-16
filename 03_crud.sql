
-- ==========================================
-- 03_crud.sql
-- Demonstrates CRUD operations.
-- Run after 01_schema.sql and 02_seed_data.sql.
-- ==========================================

USE ecommerce_db;


-- ==========================================
-- CREATE (INSERT)
-- ==========================================

-- 1. Add a new customer
INSERT INTO customers
(first_name, last_name, email, phone, city)
VALUES
('Sofia', 'Lim', 'sofia.lim@example.com',
 '09221234567', 'Tarlac City');

-- 2. Create a new order for Sofia
INSERT INTO orders
(customer_id, order_date, status)
VALUES
('6', '2026-11-10', 'Pending');


-- 3. Add products to the order
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(7, 7, 1, 999.00),
(7, 2, 1, 2499.00);


-- 4. Add payment for the order
INSERT INTO payments
(order_id, amount, payment_method, payment_date)
VALUES
(7, 3498.00, 'GCash', '2026-11-10');


-- ==========================================
-- READ (SELECT)
-- ==========================================

-- 5. Display all customers
SELECT * FROM customers;


-- 6. Display all products
SELECT * FROM products;


-- 7. Display products below 1000
SELECT product_name, price
FROM products
WHERE price < 1000;


-- 8. Display all orders
SELECT * FROM orders;


-- ==========================================
-- UPDATE
-- ==========================================

-- 9. Update a product price
UPDATE products
SET price = 2000.00
WHERE product_id = 2;


-- 10. Update an order status
UPDATE orders
SET status = 'Shipped'
WHERE order_id = 7;


-- 11. Update product stock
UPDATE products
SET stock = 40
WHERE product_id = 10;


-- 12. Mark order 5 as paid
UPDATE orders
SET status = 'Shipped'
WHERE order_id = 5;


-- Add payment for order 5
INSERT INTO payments
(order_id, amount, payment_method, payment_date)
VALUES
(5, 4196.00, 'GCash', '2026-11-11');


-- ==========================================
-- DELETE
-- ==========================================

-- 13. Create a temporary order
INSERT INTO orders
(customer_id, order_date, status)
VALUES
(5, '2026-11-12', 'Pending');


-- 14. Add an item to the temporary order
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(8, 10, 2, 749.00);


-- 15. Delete the temporary order
-- Its order items are automatically deleted.
DELETE FROM orders
WHERE order_id = 8;


-- 16. Create a temporary customer
INSERT INTO customers
(first_name, last_name, email)
VALUES
('Temp', 'User', 'temp.user@example.com');


-- 17. Delete the temporary customer
DELETE FROM customers
WHERE email = 'temp.user@example.com';


-- ==========================================
-- CONSTRAINT TESTS
-- Uncomment ONE statement at a time.
-- Each statement should produce an error.
-- ==========================================

-- Duplicate email
-- INSERT INTO customers
-- (first_name, last_name, email)
-- VALUES ('Test', 'User', 'maria.santos@example.com');


-- Negative product price
-- UPDATE products
-- SET price = -50
-- WHERE product_id = 1;


-- Negative stock
-- UPDATE products
-- SET stock = -10
-- WHERE product_id = 1;


-- Invalid customer ID
-- INSERT INTO orders
-- (customer_id, order_date)
-- VALUES (99, '2026-11-15');


-- Invalid order status
-- UPDATE orders
-- SET status = 'Lost'
-- WHERE order_id = 1;


-- Duplicate payment for the same order
-- INSERT INTO payments
-- (order_id, amount, payment_method, payment_date)
-- VALUES (1, 100.00, 'GCash', '2026-11-15');


-- Zero quantity
-- INSERT INTO order_items
-- (order_id, product_id, quantity, unit_price)
-- VALUES (1, 1, 0, 899.00);
