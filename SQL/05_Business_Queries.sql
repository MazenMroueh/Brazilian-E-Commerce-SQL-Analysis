-- ============================================
-- BUSINESS QUERY 1
-- Total Revenue Generated
-- ============================================

SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM payments;

-- ============================================
-- BUSINESS QUERY 2
-- Overall Business Summary
-- ============================================

SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT COUNT(*) FROM sellers) AS total_sellers;
    
    -- ============================================
-- BUSINESS QUERY 3
-- Monthly Revenue Trend
-- ============================================

SELECT
    YEAR(o.order_purchase_timestamp) AS year,
    MONTH(o.order_purchase_timestamp) AS month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    year,
    month;
    
-- ============================================
-- BUSINESS QUERY 4
-- Top 10 Product Categories by Revenue
-- ============================================

SELECT
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 4
-- Top 10 Product Categories by Revenue
-- ============================================

SELECT
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 6
-- Top 10 Customers by Spending
-- ============================================

SELECT
    c.customer_id,
    c.customer_city,
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_id,
    c.customer_city,
    c.customer_state
ORDER BY total_spent DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 7
-- Average Order Value (AOV)
-- ============================================

SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM
(
    SELECT
        order_id,
        SUM(payment_value) AS order_total
    FROM payments
    GROUP BY order_id
) AS order_summary;

-- ============================================
-- BUSINESS QUERY 8
-- Top 10 Best-Selling Products
-- ============================================

SELECT
    p.product_id,
    ct.product_category_name_english AS category,
    COUNT(oi.order_item_id) AS total_units_sold,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    p.product_id,
    ct.product_category_name_english
ORDER BY
    total_units_sold DESC,
    total_revenue DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 9
-- Top 10 States by Revenue
-- ============================================

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_state
ORDER BY
    total_revenue DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 10
-- Top 10 Cities by Revenue
-- ============================================

SELECT
    c.customer_city,
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_city,
    c.customer_state
ORDER BY
    total_revenue DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 11
-- Top 10 Product Categories by Number of Orders
-- ============================================

SELECT
    ct.product_category_name_english AS category,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    ct.product_category_name_english
ORDER BY
    total_orders DESC
LIMIT 10;

-- ============================================
-- BUSINESS QUERY 12
-- Average Delivery Time (Days)
-- ============================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ),
        2
    ) AS average_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ============================================
-- BUSINESS QUERY 13
-- Average Freight Cost
-- ============================================

SELECT
    ROUND(AVG(freight_value), 2) AS average_freight_cost
FROM order_items;

-- ============================================
-- BUSINESS QUERY 14
-- Most Used Payment Methods
-- ============================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_amount
FROM payments
GROUP BY payment_type
ORDER BY total_transactions DESC;


-- ============================================
-- BUSINESS QUERY 15
-- Monthly Order Trend
-- ============================================

SELECT
    YEAR(order_purchase_timestamp) AS year,
    MONTH(order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY
    year,
    month;


-- ============================================
-- BUSINESS QUERY 16
-- Order Status Distribution
-- ============================================

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM orders), 2) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ============================================
-- BUSINESS QUERY 17
-- Top 10 Customers by Number of Orders
-- ============================================

SELECT
    c.customer_id,
    c.customer_city,
    c.customer_state,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_city,
    c.customer_state
ORDER BY total_orders DESC
LIMIT 10;


-- ============================================
-- BUSINESS QUERY 18
-- Top 10 Sellers by Number of Orders
-- ============================================

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_orders DESC
LIMIT 10;


-- ============================================
-- BUSINESS QUERY 19
-- Average Review Score by Product Category
-- ============================================

SELECT
    ct.product_category_name_english AS category,
    ROUND(AVG(r.review_score), 2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM reviews r
JOIN orders o
    ON r.order_id = o.order_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY ct.product_category_name_english
HAVING COUNT(r.review_id) >= 50
ORDER BY average_review_score DESC;


-- ============================================
-- BUSINESS QUERY 20
-- Top 10 States by Average Delivery Time
-- ============================================

SELECT
    c.customer_state,
    ROUND(
        AVG(
            DATEDIFF(
                o.order_delivered_customer_date,
                o.order_purchase_timestamp
            )
        ),
        2
    ) AS average_delivery_days
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days ASC
LIMIT 10;