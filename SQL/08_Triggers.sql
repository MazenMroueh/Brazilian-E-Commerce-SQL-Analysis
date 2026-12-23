USE ecommerce_bi;

-- ============================================
-- TRIGGER 1: Prevent Negative Payment Values
-- ============================================

DELIMITER $$

CREATE TRIGGER trg_payment_validation
BEFORE INSERT ON payments
FOR EACH ROW
BEGIN
    IF NEW.payment_value < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment value cannot be negative';
    END IF;
END$$

DELIMITER ;

-- ============================================
-- TRIGGER 2: Validate Review Score
-- ============================================

DELIMITER $$

CREATE TRIGGER trg_review_score_validation
BEFORE INSERT ON reviews
FOR EACH ROW
BEGIN
    IF NEW.review_score < 1 OR NEW.review_score > 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Review score must be between 1 and 5';
    END IF;
END$$

DELIMITER ;

-- ============================================
-- TRIGGER 3: Prevent Negative Price
-- ============================================

DELIMITER $$

CREATE TRIGGER trg_order_item_price_validation
BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    IF NEW.price < 0 OR NEW.freight_value < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price and Freight Value cannot be negative';
    END IF;
END$$

DELIMITER ;

-- ============================================
-- VERIFY TRIGGERS
-- ============================================

SHOW TRIGGERS;

INSERT INTO payments
VALUES
(
'TEST_ORDER',
1,
'credit_card',
1,
-100
);

-- Test 2
INSERT INTO reviews
VALUES
(
'TEST_REVIEW',
'TEST_ORDER',
8,
NULL,
NULL,
NOW(),
NOW()
);

-- Test 3
INSERT INTO order_items
VALUES
(
'TEST_ORDER',
1,
'TEST_PRODUCT',
'TEST_SELLER',
NOW(),
-10,
5
);