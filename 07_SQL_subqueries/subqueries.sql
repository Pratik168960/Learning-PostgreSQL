-- LECTURE 7: SUBQUERIES - a query inside a query
-- Run queries one by one.

-- 1. Subquery in WHERE clause (with IN)
-- Goal: Find all customers who have at least one cancelled order.
-- Inner query finds customer_ids with cancelled orders.
-- Outer query gets their details.
SELECT *
FROM customers;

SELECT *
FROM orders;

SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE status = 'cancelled'
);

-- 2. Scalar subquery (returns exactly ONE value)
-- Goal: Find products with price greater than the average price of all products.
-- Inner query finds the single average price. Outer query compares against it.
SELECT *
FROM products;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 3. Derived table (Subquery in FROM clause)
-- Goal: Give me category name and total sales for categories having sales > 500.
-- Inner query calculates sales per category_id (aliased as category_stats).
-- Outer query joins it with the categories table to get the name.
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT c.category_id,
    c.category_name,
    category_stats.category_sales
FROM (
    SELECT p.category_id AS stat_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
    LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
) AS category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.stat_id
WHERE category_sales > 500;

-- 4. The "Pain" Query (why we need CTEs in the next lecture)
-- Goal: Customer's total spend, average spend of all customers,
-- and a flag if they are above average.
-- Notice how the EXACT SAME inner query is repeated 3 times!
SELECT 
    ct.customer_id,
    ct.customer_spend,
    ROUND(
        (SELECT AVG(customer_spend)
         FROM (
             SELECT 
                 o.customer_id,
                 SUM(oi.quantity * oi.unit_price) AS customer_spend
             FROM orders AS o
             LEFT JOIN order_items AS oi 
                 ON oi.order_id = o.order_id
             WHERE o.status = 'completed'
             GROUP BY o.customer_id
         ) AS customer_total
        ), 
        2
    ) AS avg_spend,
    ct.customer_spend > (
        SELECT AVG(customer_spend)
        FROM (
            SELECT 
                o.customer_id,
                SUM(oi.quantity * oi.unit_price) AS customer_spend
            FROM orders AS o
            LEFT JOIN order_items AS oi 
                ON oi.order_id = o.order_id
            WHERE o.status = 'completed'
            GROUP BY o.customer_id
        ) AS customer_total
    ) AS is_above_avg
FROM (
    SELECT 
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS customer_spend
    FROM orders AS o
    LEFT JOIN order_items AS oi 
        ON oi.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY o.customer_id
) AS ct;