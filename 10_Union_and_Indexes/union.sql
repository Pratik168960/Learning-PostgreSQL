-- LECTURE 10: UNION, UNION ALL AND INDEXES (final lecture)
-- Run queries one by one.

-- 1. UNION - stack two SELECTs into one result, duplicates removed
-- One list of all humans in the community: employees + customers.
-- Both SELECTs must have the SAME number of columns in the same order.
SELECT first_name, last_name, 'employee' AS role FROM employees
UNION
SELECT first_name, last_name, 'customer' AS role FROM customers;

-- 2. UNION ALL - same stacking but duplicates are KEPT
-- Compare row counts with query 1: UNION ALL result >= UNION result.
SELECT first_name, last_name, 'employee' AS role FROM employees
UNION ALL
SELECT first_name, last_name, 'customer' AS role FROM customers;

-- 3. Why the role column matters
-- Duplicates are judged on ALL selected columns together.
-- Without the role column, an employee and a customer sharing the same
-- first+last name would collapse into ONE row under UNION.
-- Run this and compare with query 1:
SELECT first_name, last_name FROM employees
UNION
SELECT first_name, last_name FROM customers;

-- 4. INDEX - make lookups on a column fast
-- Builds a sorted B-Tree structure mapping email value -> row location,
-- like the index page of a book.
CREATE INDEX idx_customer_email ON customers(email);
