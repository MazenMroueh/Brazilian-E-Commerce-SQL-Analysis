USE ecommerce_bi;

-- ============================================
-- LOAD CUSTOMERS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_customers_dataset.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
customer_id,
customer_unique_id,
customer_zip_code_prefix,
customer_city,
customer_state
);

-- ============================================
-- LOAD SELLERS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_sellers_dataset.csv'
INTO TABLE sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
seller_id,
seller_zip_code_prefix,
seller_city,
seller_state
);

-- ============================================
-- LOAD PRODUCTS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_products_dataset.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
product_id,
product_category_name,
product_name_length,
product_description_length,
product_photos_qty,
product_weight_g,
product_length_cm,
product_height_cm,
product_width_cm
);

-- ============================================
-- LOAD CATEGORY TRANSLATION
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/product_category_name_translation.csv'
INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
product_category_name,
product_category_name_english
);

-- ============================================
-- LOAD GEOLOCATION
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_geolocation_dataset.csv'
INTO TABLE geolocation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
geolocation_zip_code_prefix,
geolocation_lat,
geolocation_lng,
geolocation_city,
geolocation_state
);

-- ============================================
-- LOAD ORDERS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
order_id,
customer_id,
order_status,
@purchase,
@approved,
@carrier,
@delivered,
@estimated
)
SET
order_purchase_timestamp = NULLIF(@purchase,''),
order_approved_at = NULLIF(@approved,''),
order_delivered_carrier_date = NULLIF(@carrier,''),
order_delivered_customer_date = NULLIF(@delivered,''),
order_estimated_delivery_date = NULLIF(@estimated,'');

-- ============================================
-- LOAD ORDER ITEMS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_order_items_dataset.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
order_id,
order_item_id,
product_id,
seller_id,
@shipping,
price,
freight_value
)
SET
shipping_limit_date = NULLIF(@shipping,'');

-- ============================================
-- LOAD PAYMENTS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_order_payments_dataset.csv'
INTO TABLE payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
order_id,
payment_sequential,
payment_type,
payment_installments,
payment_value
);

-- ============================================
-- LOAD REVIEWS
-- ============================================

LOAD DATA LOCAL INFILE 'D:/E-Commerce-Business-Intelligence-System/Dataset/olist_order_reviews_dataset.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
review_id,
order_id,
review_score,
review_comment_title,
review_comment_message,
@creation,
@answer
)
SET
review_creation_date = NULLIF(@creation,''),
review_answer_timestamp = NULLIF(@answer,'');

-- ============================================
-- VERIFY DATA
-- ============================================

SELECT 'customers' AS table_name, COUNT(*) AS rows_count FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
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

