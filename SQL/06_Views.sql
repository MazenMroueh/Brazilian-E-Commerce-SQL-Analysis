USE ecommerce_bi;

-- ============================================
-- VIEW 1: Customer Order Summary
-- ============================================

CREATE OR REPLACE VIEW vw_customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_city,
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(p.payment_value),2) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_id,
    c.customer_city,
    c.customer_state;


-- ============================================
-- VIEW 2: Seller Revenue Summary
-- ============================================

CREATE OR REPLACE VIEW vw_seller_revenue_summary AS
SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(SUM(oi.price),2) AS total_revenue
FROM sellers s
JOIN order_items oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state;


-- ============================================
-- VIEW 3: Product Sales Summary
-- ============================================

CREATE OR REPLACE VIEW vw_product_sales_summary AS
SELECT
    p.product_id,
    ct.product_category_name_english AS category,
    COUNT(oi.order_item_id) AS units_sold,
    ROUND(SUM(oi.price),2) AS revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
GROUP BY
    p.product_id,
    ct.product_category_name_english;


-- ============================================
-- VIEW 4: Monthly Revenue Summary
-- ============================================

CREATE OR REPLACE VIEW vw_monthly_revenue AS
SELECT
    YEAR(o.order_purchase_timestamp) AS year,
    MONTH(o.order_purchase_timestamp) AS month,
    ROUND(SUM(pay.payment_value),2) AS revenue
FROM orders o
JOIN payments pay
    ON o.order_id = pay.order_id
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp);


-- ============================================
-- VIEW 5: Order Details
-- ============================================

CREATE OR REPLACE VIEW vw_order_details AS
SELECT
    o.order_id,
    o.order_purchase_timestamp,
    o.order_status,
    c.customer_city,
    c.customer_state,
    p.product_id,
    ct.product_category_name_english AS category,
    s.seller_city,
    s.seller_state,
    oi.price,
    oi.freight_value
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
JOIN sellers s
    ON oi.seller_id = s.seller_id;


-- ============================================
-- VIEW 6: Payment Summary
-- ============================================

CREATE OR REPLACE VIEW vw_payment_summary AS
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value),2) AS total_payment,
    ROUND(AVG(payment_value),2) AS average_payment
FROM payments
GROUP BY payment_type;


-- ============================================
-- VIEW 7: Delivery Performance
-- ============================================

CREATE OR REPLACE VIEW vw_delivery_performance AS
SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date,
    DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    ) AS delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-- ============================================
-- VERIFY ALL VIEWS
-- ============================================

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SELECT * FROM vw_customer_order_summary LIMIT 10;

SELECT * FROM vw_seller_revenue_summary LIMIT 10;

SELECT * FROM vw_product_sales_summary LIMIT 10;

SELECT * FROM vw_monthly_revenue;

SELECT * FROM vw_order_details LIMIT 10;

SELECT * FROM vw_payment_summary;

SELECT * FROM vw_delivery_performance LIMIT 10;