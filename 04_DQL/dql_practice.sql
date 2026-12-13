-- LECTURE 4: DQL PRACTICE - Data Query Language
-- Run queries one by one (select query -> Ctrl+E Ctrl+E)
-- Assumes dml_setup.sql has been run (products, customers, categories exist)

-- 1. SELECT all columns
SELECT * FROM products;

-- 2. SELECT specific columns with alias
SELECT 
    product_id, 
    product_name AS "Product Name", 
    stock_quantity
FROM products;

-- 3. SELECT all customers
SELECT * FROM customers;

-- 4. DISTINCT - remove duplicates
SELECT DISTINCT country FROM customers;

-- 5. WHERE - simple condition
SELECT * FROM products
WHERE price > 200;

-- 6. WHERE with AND - both conditions must be true
-- Products with stock > 0 AND price > 150
SELECT * FROM products
WHERE stock_quantity > 0
    AND price > 150;

-- 7. WHERE with OR - at least one condition must be true
-- Products with 0 stock OR price < 150
SELECT * FROM products
WHERE stock_quantity = 0
    OR price < 150;

-- 8. WHERE with NOT - negate a condition
-- Products that are NOT active
SELECT * FROM products
WHERE NOT is_active;

-- 9. WHERE with range (two conditions)
-- Products with price >= 120 AND price <= 200
SELECT * FROM products
WHERE price >= 120 AND price <= 200;

-- 10. BETWEEN - cleaner way to write range
SELECT * FROM products
WHERE price BETWEEN 120 AND 200;

-- 11. Look at categories first
SELECT * FROM categories;

-- 12. Multiple OR conditions (verbose way)
-- Products from Electronics (1), Books (3), Clothing (4)
SELECT * FROM products
WHERE category_id = 1 
    OR category_id = 3 
    OR category_id = 4;

-- 13. IN - cleaner way to write multiple OR
SELECT * FROM products
WHERE category_id IN (1, 3, 4, 5);

-- 14. Add some Wireless products for LIKE demo
INSERT INTO products
(product_name, price, stock_quantity, category_id)
VALUES
('Wireless keyboard', 100, 20, 1),
('Wireless light', 200, 0, 1),
('Wireless headphones', 150, 0, 1);

-- 15. LIKE - pattern matching
-- % means "any characters before/after"
-- '%less%' matches anything containing "less" (Wireless, etc.)
SELECT * FROM products
WHERE product_name LIKE '%less%';

-- 16. Look at all customers
SELECT * FROM customers;

-- 17. IS NOT NULL - customers who have phone numbers
SELECT * FROM customers
WHERE phone IS NOT NULL;

-- 18. COALESCE - replace NULL with a default value
SELECT 
    first_name,
    last_name,
    COALESCE(phone, 'Phone number unavailable') AS phone_num,
    COALESCE(city, 'No city') AS city_name
FROM customers;

-- 19. ORDER BY - sort by price (DESC = expensive first)
SELECT * FROM products
ORDER BY price DESC;

-- 20. ORDER BY multiple columns
-- First sort by category (DESC), then by price within each category (ASC)
SELECT * FROM products
ORDER BY category_id DESC, price ASC;

-- 21. LIMIT - top 10 most expensive products
SELECT * FROM products
ORDER BY price DESC
LIMIT 10;

-- 22. Pagination with LIMIT + OFFSET
-- Page 1: OFFSET 0 (skip 0, take 10)
-- Page 2: OFFSET 10 (skip 10, take 10)
-- Page 3: OFFSET 20 (skip 20, take 10)
-- Formula: offset = (page - 1) * limit
SELECT * FROM products 
ORDER BY product_id
LIMIT 10
OFFSET 10;