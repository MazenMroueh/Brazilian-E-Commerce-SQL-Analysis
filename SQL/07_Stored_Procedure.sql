USE ecommerce_bi;

-- ============================================
-- PROCEDURE 1: Revenue by Year
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetRevenueByYear(IN p_year INT)
BEGIN
    SELECT
        YEAR(o.order_purchase_timestamp) AS Year,
        ROUND(SUM(p.payment_value),2) AS Total_Revenue
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    WHERE YEAR(o.order_purchase_timestamp) = p_year
    GROUP BY YEAR(o.order_purchase_timestamp);
END$$

DELIMITER ;

-- ============================================
-- PROCEDURE 2: Customer Purchase History
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetCustomerOrders(IN p_customer_id VARCHAR(32))
BEGIN
    SELECT
        o.order_id,
        o.order_purchase_timestamp,
        o.order_status,
        SUM(pay.payment_value) AS Order_Value
    FROM orders o
    JOIN payments pay
        ON o.order_id = pay.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY
        o.order_id,
        o.order_purchase_timestamp,
        o.order_status;
END$$

DELIMITER ;

-- ============================================
-- PROCEDURE 3: Seller Performance
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetSellerPerformance(IN p_seller_id VARCHAR(32))
BEGIN
    SELECT
        s.seller_id,
        s.seller_city,
        s.seller_state,
        COUNT(DISTINCT oi.order_id) AS Total_Orders,
        ROUND(SUM(oi.price),2) AS Total_Revenue
    FROM sellers s
    JOIN order_items oi
        ON s.seller_id = oi.seller_id
    WHERE s.seller_id = p_seller_id
    GROUP BY
        s.seller_id,
        s.seller_city,
        s.seller_state;
END$$

DELIMITER ;

-- ============================================
-- PROCEDURE 4: Product Sales
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetProductSales(IN p_product_id VARCHAR(32))
BEGIN
    SELECT
        p.product_id,
        COUNT(oi.order_item_id) AS Units_Sold,
        ROUND(SUM(oi.price),2) AS Revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    WHERE p.product_id = p_product_id
    GROUP BY p.product_id;
END$$

DELIMITER ;

-- ============================================
-- PROCEDURE 5: Orders by State
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetOrdersByState(IN p_state CHAR(2))
BEGIN
    SELECT
        c.customer_state,
        COUNT(o.order_id) AS Total_Orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE c.customer_state = p_state
    GROUP BY c.customer_state;
END$$

DELIMITER ;

CALL GetRevenueByYear(2018);

CALL GetCustomerOrders('06b8999e2fba1a1fbc88172c00ba8bc7');

CALL GetSellerPerformance('3442f8959a84dea7ee197c632cb2df15');

CALL GetProductSales('4244733e06e7ecb4970a6e2683c13e61');

CALL GetOrdersByState('SP');