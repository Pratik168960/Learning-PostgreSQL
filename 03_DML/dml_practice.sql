-- LECTURE 3: DML PRACTICE - Data Manipulation Language
-- Run dml_setup.sql FIRST, then run these queries one by one.

-- 1. INSERT - single row into customers
INSERT INTO customers
(
    first_name,
    last_name,
    email,
    phone,
    city,
    country
)
VALUES
(
    'John',
    'Doe',
    'john.doe@gmail.com',
    '9999999999',
    'Mumbai',
    'India'
);

SELECT * FROM customers;

-- 2. INSERT - multiple rows into categories
SELECT * FROM categories;

INSERT INTO categories
(
    category_name,
    description
)
VALUES
('Dairy', 'Dairy products'),
('Gym', 'Gym products'),
('Cold drinks', 'cold drinks description');

SELECT * FROM categories;

-- 3. UPDATE - with WHERE (safe, only one row changes)
SELECT * FROM products;

UPDATE products
SET stock_quantity = 50
WHERE product_id = 1;

SELECT * FROM products WHERE product_id = 1;

-- 4. UPDATE - WITHOUT WHERE (dangerous, ALL rows change)
UPDATE products
SET is_active = FALSE;

SELECT * FROM products;

-- 5. UPDATE - calculation on every row (no WHERE)
UPDATE products
SET price = price + 100;

SELECT * FROM products;

-- 6. UPDATE - calculation on one row (with WHERE)
UPDATE products
SET price = price + 200
WHERE product_id = 3;

SELECT * FROM products WHERE product_id = 3;

-- 7. DELETE - ON DELETE CASCADE demo
-- First look at order 1 and its line items
SELECT * FROM orders;

SELECT * FROM order_items
WHERE order_id = 1;

-- Delete the order. Its order_items AND payment are deleted automatically
-- because both tables have ON DELETE CASCADE on order_id.
DELETE FROM orders
WHERE order_id = 1;

-- Verify: order gone, its items gone, its payment gone
SELECT * FROM orders WHERE order_id = 1;
SELECT * FROM order_items WHERE order_id = 1;
SELECT * FROM payments WHERE order_id = 1;

-- 8. NULL check - customers without phone numbers
SELECT customer_id, first_name, phone
FROM customers
WHERE phone IS NULL;