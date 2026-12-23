USE ecommerce_bi;

-- ============================================
-- QUERY OPTIMIZATION USING EXPLAIN
-- ============================================

-- 1. Orders by Customer
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = '06b8999e2fba1a1fbc88172c00ba8bc7';


-- 2. Products by Category
EXPLAIN
SELECT *
FROM products
WHERE product_category_name = 'bed_bath_table';


-- 3. Payments by Type
EXPLAIN
SELECT *
FROM payments
WHERE payment_type = 'credit_card';


-- 4. Orders by Status
EXPLAIN
SELECT *
FROM orders
WHERE order_status = 'delivered';


-- 5. Order Items by Seller
EXPLAIN
SELECT *
FROM order_items
WHERE seller_id = '3442f8959a84dea7ee197c632cb2df15';


-- 6. Revenue by Seller
EXPLAIN
SELECT
    seller_id,
    ROUND(SUM(price),2) AS revenue
FROM order_items
GROUP BY seller_id;


-- 7. Customers by State
EXPLAIN
SELECT *
FROM customers
WHERE customer_state = 'SP';


-- 8. Top Revenue Categories
EXPLAIN
SELECT
    p.product_category_name,
    SUM(oi.price) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;


-- 9. Monthly Orders
EXPLAIN
SELECT
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp);


-- 10. Average Review Score
EXPLAIN
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY review_score;

-- Verify

-- Run:

SHOW INDEX FROM orders;

SHOW INDEX FROM customers;

SHOW INDEX FROM sellers;

SHOW INDEX FROM products;

SHOW INDEX FROM order_items;

SHOW INDEX FROM payments;

SHOW INDEX FROM reviews;