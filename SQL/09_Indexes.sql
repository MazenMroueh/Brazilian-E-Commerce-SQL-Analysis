USE ecommerce_bi;

-- ============================================
-- INDEX 1: Orders
-- ============================================

CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_orders_purchase_date
ON orders(order_purchase_timestamp);

CREATE INDEX idx_orders_status
ON orders(order_status);

-- ============================================
-- INDEX 2: Customers
-- ============================================

CREATE INDEX idx_customer_state
ON customers(customer_state);

CREATE INDEX idx_customer_city
ON customers(customer_city);

-- ============================================
-- INDEX 3: Sellers
-- ============================================

CREATE INDEX idx_seller_state
ON sellers(seller_state);

CREATE INDEX idx_seller_city
ON sellers(seller_city);

-- ============================================
-- INDEX 4: Products
-- ============================================

CREATE INDEX idx_product_category
ON products(product_category_name);

-- ============================================
-- INDEX 5: Order Items
-- ============================================

CREATE INDEX idx_orderitems_product
ON order_items(product_id);

CREATE INDEX idx_orderitems_seller
ON order_items(seller_id);

CREATE INDEX idx_orderitems_order
ON order_items(order_id);

-- ============================================
-- INDEX 6: Payments
-- ============================================

CREATE INDEX idx_payment_type
ON payments(payment_type);

-- ============================================
-- INDEX 7: Reviews
-- ============================================

CREATE INDEX idx_review_score
ON reviews(review_score);

-- ============================================
-- VERIFY INDEXES
-- ============================================

SHOW INDEX FROM orders;
SHOW INDEX FROM customers;
SHOW INDEX FROM sellers;
SHOW INDEX FROM products;
SHOW INDEX FROM order_items;
SHOW INDEX FROM payments;
SHOW INDEX FROM reviews;