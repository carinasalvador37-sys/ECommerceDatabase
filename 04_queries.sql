
-- ==========================================
-- 04_queries.sql
-- Demonstrates SQL queries and operations.
-- Run after 01_schema.sql and 02_seed_data.sql.
-- ==========================================

USE ecommerce_db;


-- ==========================================
-- 1. FILTERING
-- ==========================================

-- Q1. Products with prices between 800 and 3000
SELECT product_name, price
FROM products
WHERE price BETWEEN 800 AND 3000
ORDER BY price DESC;



-- Q2. Search products containing Python or SQL
SELECT product_name, price
FROM products
WHERE product_name LIKE '%PYTHON%'
   OR product_name LIKE '%SQL%';


-- ==========================================
-- 2. JOINS
-- ==========================================

-- Q3. Display orders with customer names
SELECT
    orders.order_id,
    customers.first_name,
    customers.last_name,
    orders.order_date,
    orders.status
FROM orders
JOIN customers
ON orders.customer_id = customers.customer_id;


-- Q4. Display products purchased by customers
SELECT
    customers.first_name,
    orders.order_id,
    products.product_name,
    order_items.quantity,
    order_items.unit_price
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
JOIN order_items
ON orders.order_id = order_items.order_id
JOIN products
ON order_items.product_id = products.product_id;


-- Q5. Find customers who have never ordered
SELECT
    customers.first_name,
    customers.last_name
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;


-- ==========================================
-- 3. AGGREGATION
-- ==========================================

-- Q6. Calculate the total amount of each order
SELECT
    order_id,
    SUM(quantity * unit_price) AS order_total
FROM order_items
GROUP BY order_id;


-- Q7. Count products and calculate average price
-- for each category
SELECT
    categories.category_name,
    COUNT(products.product_id) AS total_products,
    ROUND(AVG(products.price), 2) AS average_price
FROM categories
LEFT JOIN products
ON categories.category_id = products.category_id
GROUP BY categories.category_id, categories.category_name;


-- Q8. Calculate total sales for each category
SELECT
    categories.category_name,
    SUM(order_items.quantity * order_items.unit_price)
        AS total_sales
FROM order_items
JOIN orders
ON order_items.order_id = orders.order_id
JOIN products
ON order_items.product_id = products.product_id
JOIN categories
ON products.category_id = categories.category_id
WHERE orders.status <> 'Cancelled'
GROUP BY categories.category_id, categories.category_name;


-- Q9. Find customers who spent more than 5000
SELECT
    customers.first_name,
    customers.last_name,
    SUM(order_items.quantity * order_items.unit_price)
        AS total_spent
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
JOIN order_items
ON orders.order_id = order_items.order_id
GROUP BY customers.customer_id,
         customers.first_name,
         customers.last_name
HAVING total_spent > 5000;


-- ==========================================
-- 4. SUBQUERY
-- ==========================================

-- Q10. Find products more expensive than
-- the average product price
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- ==========================================
-- 5. PAYMENT QUERIES
-- ==========================================

-- Q11. Display payments grouped by payment method
SELECT
    payment_method,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method;


-- Q12. Find orders without payments
SELECT
    orders.order_id,
    orders.order_date,
    orders.status
FROM orders
LEFT JOIN payments
ON orders.order_id = payments.order_id
WHERE payments.payment_id IS NULL;


-- ==========================================
-- 6. INVENTORY QUERY
-- ==========================================

-- Q13. Find products with low stock
SELECT product_name, stock
FROM products
WHERE stock < 30
ORDER BY stock ASC;


-- ==========================================
-- 7. SALES REPORT
-- ==========================================

-- Q14. Calculate total sales per month
SELECT
    DATE_FORMAT(orders.order_date, '%Y-%m') AS sales_month,
    SUM(order_items.quantity * order_items.unit_price)
        AS total_sales
FROM orders
JOIN order_items
ON orders.order_id = order_items.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY sales_month
ORDER BY sales_month;


-- ==========================================
-- 8. QUERY OPTIMIZATION
-- ==========================================

-- Q15. Check how MySQL executes an order search
EXPLAIN
SELECT *
FROM orders
WHERE order_date >= '2026-10-01';


-- Q16. Check how MySQL executes a product search
EXPLAIN
SELECT *
FROM products
WHERE product_name = 'Wireless Mouse';


-- Q17. Checking Everything

SELECT * FROM customers;

SELECT * FROM categories;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM payments;
