-- LECTURE 5: SQL JOINS - combining rows from multiple tables
-- Run queries one by one. Assumes all tables from setup exist.

-- PART A: The 5 join types (theory with orders + employees)

-- Look at orders first. Notice employee_id is NULL for web orders.
SELECT * FROM orders;

-- 1. INNER JOIN - only rows where BOTH sides match
-- Orders processed by employees. Web orders (NULL employee_id) are excluded.
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
    INNER JOIN employees AS e ON o.employee_id = e.employee_id;

-- 2. LEFT JOIN - ALL rows from left table, matched or not
-- All orders. Web orders show NULL for employee columns.
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
    LEFT JOIN employees AS e ON o.employee_id = e.employee_id;

-- 3. RIGHT JOIN - ALL rows from right table, matched or not
-- All employees. Employees with no orders show NULL for order columns.
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
    RIGHT JOIN employees AS e ON o.employee_id = e.employee_id;

-- 4. FULL OUTER JOIN - ALL rows from BOTH tables
-- Everything. Unmatched sides show NULL.
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
    FULL OUTER JOIN employees AS e ON o.employee_id = e.employee_id;

-- 5. CROSS JOIN - every row of left × every row of right (Cartesian product)
-- No ON condition. 4 departments × 9 categories = 36 rows.
SELECT * 
FROM departments
CROSS JOIN categories;

-- PART B: Real-world join examples

-- 6. Customers who NEVER placed an order
-- LEFT JOIN keeps all customers. WHERE IS NULL filters to unmatched ones.
SELECT 
    c.first_name,
    c.email,
    o.status,
    o.order_id
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status IS NULL;

-- 7. Orders that have NOT been paid
-- Same pattern: LEFT JOIN + WHERE IS NULL on the right table's key.
SELECT * 
FROM orders AS o
LEFT JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_id IS NULL;

-- 8. Full order report - join 5 tables at once
-- orders -> order_items -> products -> categories, plus customers
SELECT 
    o.order_id,
    o.status,
    oi.product_id,
    oi.unit_price,
    p.product_name,
    p.price,
    c.category_name,
    cu.first_name,
    cu.last_name
FROM orders AS o
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
LEFT JOIN products AS p ON p.product_id = oi.product_id
LEFT JOIN categories AS c ON c.category_id = p.category_id
LEFT JOIN customers AS cu ON cu.customer_id = o.customer_id;

-- 9. SELF JOIN - employees with their manager's info
-- Same table joined to itself with two different aliases.
SELECT 
    emp.first_name AS "Employee First Name",
    emp.last_name AS "Employee Last Name",
    manager_tbl.first_name AS "Manager First Name",
    manager_tbl.last_name AS "Manager Last Name"
FROM employees AS emp
LEFT JOIN employees AS manager_tbl ON emp.manager_id = manager_tbl.employee_id;