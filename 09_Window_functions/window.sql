-- LECTURE 9: WINDOW FUNCTIONS - aggregates without collapsing rows
-- Run queries one by one.

-- 1. Reminder: GROUP BY collapses rows
-- One row per category. Individual products are gone from the result.
SELECT 
    category_id,
    SUM(price) AS product_sum
FROM products
GROUP BY category_id;

-- 2. Window function: same sum, but every product row stays
-- PARTITION BY = group for the calculation only, rows are NOT collapsed.
-- Each product now carries its own category's total in an extra column.
SELECT
    *,
    SUM(price) OVER (PARTITION BY category_id) AS category_total_price
FROM products;

-- 3. Empty OVER () = one partition containing the whole table
-- Global average price repeated on every row
SELECT 
    *,
    AVG(price) OVER () AS avg_price
FROM products;

-- 4. Ranking products by price (most expensive first)
-- ROW_NUMBER: unique number for every row, ties get different numbers
-- RANK:       ties share a rank, next rank skips numbers (1,2,2,4)
-- DENSE_RANK: ties share a rank, next rank does not skip (1,2,2,3)
SELECT 
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS prod_row_num,
    RANK() OVER (ORDER BY price DESC) AS prod_rank,
    DENSE_RANK() OVER (ORDER BY price DESC) AS prod_dense_rank
FROM products;