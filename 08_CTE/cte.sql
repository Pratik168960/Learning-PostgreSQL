-- LECTURE 8: CTE PRACTICE - Common Table Expressions
-- Run queries one by one.

-- 1. Reminder: the derived table version from Lecture 7
-- Same logic, but the inner query is buried inside the FROM clause
SELECT c.category_name,
    category_stats.category_sales
FROM (
    SELECT p.category_id AS stat_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
    LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
) AS category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.stat_id;

-- 2. The CTE version of the exact same query
-- WITH defines the inner query at the TOP with a name.
-- The main query below reads top to bottom. Compare output with query 1: identical.
WITH category_stats AS (
    SELECT 
        p.category_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
    LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
)
SELECT 
    c.category_name,
    category_stats.category_sales
FROM category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.category_id;

-- 3. Multiple CTEs - chained like steps of a recipe
-- category_stats = sales per category
-- hsc = highest selling category (built FROM the first CTE)
WITH category_stats AS (
    SELECT 
        p.category_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
    LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
),
hsc AS (
    SELECT * FROM category_stats
    ORDER BY category_sales DESC
    LIMIT 1
)
SELECT 
    c.category_name,
    hsc.category_sales
FROM hsc
LEFT JOIN categories AS c ON c.category_id = hsc.category_id;

-- 4. Reusability - one CTE used three times in a single query
-- Lecture 7's pain query becomes short and readable.
-- customer_total appears in FROM once and inside SELECT subqueries twice.
WITH customer_total AS (
    SELECT 
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS customer_spend
    FROM orders AS o
    LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY o.customer_id
)
SELECT 
    ct.customer_id,
    ct.customer_spend,
    ROUND((SELECT AVG(customer_spend) FROM customer_total), 2) AS avg_spend,
    ct.customer_spend > (SELECT AVG(customer_spend) FROM customer_total) AS is_above_avg
FROM customer_total AS ct;