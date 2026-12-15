-- LECTURE 6: AGGREGATION - turning many rows into summary numbers
-- Run queries one by one.

-- 1. Total customers vs customers with phone numbers
SELECT * FROM customers;

-- COUNT(*) counts every row. COUNT(phone) skips NULL phones.
SELECT 
    COUNT(*) AS cust_count,
    COUNT(phone) AS cust_with_phone_number
FROM customers;

-- COUNT(DISTINCT col) counts unique values only
SELECT COUNT(DISTINCT country) FROM customers;

-- 2. Total revenue across all orders
-- First see the per-line value: quantity × unit price
SELECT 
    order_item_id,
    quantity,
    unit_price,
    quantity * unit_price AS total_selling_val
FROM order_items;

-- Then sum all line values in one number
SELECT SUM(quantity * unit_price) AS total_revenue FROM order_items;

-- 3. Average product price (ROUND keeps 2 decimal places)
SELECT * FROM products;

SELECT 
    ROUND(AVG(price), 2) AS avg_price
FROM products;

-- 4. Min and max price - two ways
-- Slow way: sort and take first row
SELECT price FROM products ORDER BY price ASC LIMIT 1;

-- Fast way: aggregate functions
SELECT MIN(price) AS minimum_price, MAX(price) AS max_price
FROM products;

-- 5. All aggregates in one query (product catalog summary)
SELECT 
    COUNT(*) AS total_product,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    SUM(stock_quantity) AS total_stock
FROM products;

-- 6. GROUP BY - one summary row per group
-- Product count in each category
SELECT category_id, COUNT(*) 
FROM products
GROUP BY category_id;

-- 7. GROUP BY two columns - active vs inactive inside each category
SELECT category_id, is_active, COUNT(*) 
FROM products
GROUP BY category_id, is_active;

-- 8. GROUP BY with JOIN - include the category name in results
SELECT 
    p.category_id, 
    c.category_name,
    COUNT(*) 
FROM products AS p
LEFT JOIN categories AS c ON c.category_id = p.category_id
GROUP BY p.category_id, c.category_name;

-- 9. HAVING - filter GROUPS after grouping
-- Categories with more than 5 products
SELECT category_id, COUNT(*) 
FROM products
GROUP BY category_id
HAVING COUNT(*) > 5;

-- 10. WHERE + GROUP BY + HAVING together
-- Departments with more than one managed employee
SELECT 
    department_id,
    COUNT(*),
    SUM(salary) AS total_dep_salary
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 1;

-- Extended: same query but also require total salary above 200000
SELECT 
    department_id,
    COUNT(*),
    SUM(salary) AS total_dep_salary
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 1 AND SUM(salary) > 200000;