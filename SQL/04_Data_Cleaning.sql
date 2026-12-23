USE ecommerce_bi;

-- ============================================
-- DATA CLEANING & DATA QUALITY CHECKS
-- ============================================

-- ============================================
-- STEP 1: Verify Row Counts
-- ============================================

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL 
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'category_translation', COUNT(*) FROM category_translation
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation;

-- ============================================
-- 2. CHECK FOR DUPLICATE PRIMARY KEYS
-- ============================================

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT seller_id, COUNT(*)
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

SELECT review_id, COUNT(*)
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

-- ============================================
-- 3. CHECK NULL VALUES
-- ============================================

SELECT COUNT(*) AS null_product_category
FROM products
WHERE product_category_name IS NULL;

SELECT COUNT(*) AS null_product_name_length
FROM products
WHERE product_name_length IS NULL;

SELECT COUNT(*) AS null_product_description_length
FROM products
WHERE product_description_length IS NULL;

SELECT COUNT(*) AS null_review_comment_title
FROM reviews
WHERE review_comment_title IS NULL;

SELECT COUNT(*) AS null_review_comment_message
FROM reviews
WHERE review_comment_message IS NULL;

-- ============================================
-- 4. CHECK NEGATIVE VALUES
-- ============================================

SELECT *
FROM order_items
WHERE price < 0
   OR freight_value < 0;

SELECT *
FROM payments
WHERE payment_value <= 0;

-- ============================================
-- 5. CHECK DATE CONSISTENCY
-- ============================================

SELECT *
FROM orders
WHERE order_purchase_timestamp > order_estimated_delivery_date;

SELECT *
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

-- ============================================
-- 6. STANDARDIZE CITY NAMES
-- ============================================

UPDATE customers
SET customer_city = LOWER(TRIM(customer_city));

UPDATE sellers
SET seller_city = LOWER(TRIM(seller_city));

UPDATE geolocation
SET geolocation_city = LOWER(TRIM(geolocation_city));

-- ============================================
-- 7. VERIFY DATA AFTER CLEANING
-- ============================================

SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS orders FROM orders;
SELECT COUNT(*) AS products FROM products;
SELECT COUNT(*) AS sellers FROM sellers;
SELECT COUNT(*) AS payments FROM payments;
SELECT COUNT(*) AS reviews FROM reviews;

-- ============================================
-- STEP 2: CHECK FOR NULL VALUES
-- ============================================

-- Customers
SELECT *
FROM customers
WHERE customer_id IS NULL
   OR customer_unique_id IS NULL;

-- Orders
SELECT *
FROM orders
WHERE order_id IS NULL
   OR customer_id IS NULL;

-- Products
SELECT *
FROM products
WHERE product_id IS NULL;

-- Sellers
SELECT *
FROM sellers
WHERE seller_id IS NULL;

-- Payments
SELECT *
FROM payments
WHERE order_id IS NULL;

-- Reviews
SELECT *
FROM reviews
WHERE review_id IS NULL
   OR order_id IS NULL;

-- Geolocation
SELECT *
FROM geolocation
WHERE geolocation_zip_code_prefix IS NULL;

-- Category Translation
SELECT *
FROM category_translation
WHERE product_category_name IS NULL;

-- ============================================
-- STEP 3: CHECK FOR DUPLICATE RECORDS
-- ============================================

-- Customers
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Orders
SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Order Items
SELECT order_id, order_item_id, COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

-- Products
SELECT product_id, COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- Sellers
SELECT seller_id, COUNT(*) AS duplicate_count
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

-- Payments
SELECT order_id, payment_sequential, COUNT(*) AS duplicate_count
FROM payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

-- Reviews
SELECT review_id, COUNT(*) AS duplicate_count
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

-- Geolocation
SELECT geolocation_zip_code_prefix,
       geolocation_lat,
       geolocation_lng,
       COUNT(*) AS duplicate_count
FROM geolocation
GROUP BY geolocation_zip_code_prefix,
         geolocation_lat,
         geolocation_lng
HAVING COUNT(*) > 1;

-- Category Translation
SELECT product_category_name, COUNT(*) AS duplicate_count
FROM category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;

-- ============================================
-- STEP 4: STANDARDIZE TEXT DATA
-- ============================================

-- Customers
UPDATE customers
SET customer_city = LOWER(TRIM(customer_city)),
    customer_state = UPPER(TRIM(customer_state));

-- Sellers
UPDATE sellers
SET seller_city = LOWER(TRIM(seller_city)),
    seller_state = UPPER(TRIM(seller_state));

-- Products
UPDATE products
SET product_category_name = LOWER(TRIM(product_category_name));

-- Category Translation
UPDATE category_translation
SET product_category_name = LOWER(TRIM(product_category_name)),
    product_category_name_english = LOWER(TRIM(product_category_name_english));

-- Geolocation
UPDATE geolocation
SET geolocation_city = LOWER(TRIM(geolocation_city)),
    geolocation_state = UPPER(TRIM(geolocation_state));


-- Step 5: Verify the Updates
-- ============================================
-- VERIFY STANDARDIZATION
-- ============================================

SELECT DISTINCT customer_state
FROM customers
ORDER BY customer_state;

SELECT DISTINCT seller_state
FROM sellers
ORDER BY seller_state;

SELECT DISTINCT geolocation_state
FROM geolocation
ORDER BY geolocation_state;

-- ============================================
-- STEP 5: VALIDATE DATE VALUES
-- ============================================

-- Orders delivered before purchase (should not happen)
SELECT *
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

-- Orders approved before purchase (should not happen)
SELECT *
FROM orders
WHERE order_approved_at < order_purchase_timestamp;

-- Shipping limit before purchase (should not happen)
SELECT oi.*
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE oi.shipping_limit_date < o.order_purchase_timestamp;

-- ============================================
-- STEP 6: FINAL DATA QUALITY SUMMARY
-- ============================================

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Rows FROM customers
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments
UNION ALL
SELECT 'Reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'Category Translation', COUNT(*) FROM category_translation
UNION ALL
SELECT 'Geolocation', COUNT(*) FROM geolocation;