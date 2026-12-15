/*          LECTURE 7: SUBQUERIES

THE GOAL:
*  Understand what a subquery is (a query nested inside another).
*  Use subqueries in the WHERE clause (to filter rows).
*  Use subqueries as scalar values (single number comparisons).
*  Use subqueries in the FROM clause (as "derived tables").
*  See the limitations of subqueries (why CTEs exist in the next lecture).

CORE CONCEPTS:

1. What is a subquery?
    *  A SELECT statement written inside parentheses ( ... ) inside another query.
    *  The database runs the INNER query first, then passes its result to the OUTER query.
    *  Always test the inner query by itself first to make sure it gives what you expect.

2. Subquery in WHERE (Filtering):
    *  Pattern: WHERE column IN (SELECT ...)
    *  Example: Customers with cancelled orders. The inner query gives a list of IDs,
       the outer query says "give me customers whose ID is in this list".
    *  Also works with =, >, < when the inner query returns exactly ONE row/value.

3. Scalar subquery (Returns ONE value):
    *  Example: WHERE price > (SELECT AVG(price) FROM products)
    *  Because AVG() returns exactly one number, the outer query can compare against it.
    *  If the inner query returned multiple rows here, Postgres would throw an error.

4. Derived table (Subquery in FROM):
    *  A subquery used as a table source. MUST have an alias (e.g., AS category_stats).
    *  The outer query treats the result of the inner query exactly like a normal table.
    *  Useful for combining aggregated data with JOINs (like getting category names
       after grouping by category_id).

5. The "Copy-Paste" Problem (Query 4):
    *  Sometimes you need the same derived table multiple times in one query
       (e.g., customer spend AND average spend AND comparison flag).
    *  With subqueries, you have to COPY-PASTE the exact same inner query everywhere.
    *  This makes the code massive, hard to read, and hard to debug.
    *  SOLUTION: Common Table Expressions (CTEs) in the next lecture solve this
       by letting you define the inner query ONCE at the top and reuse it.

QUICK RECAP:
*  Subqueries are evaluated inside-out (inner runs first).
*  WHERE subqueries filter rows (IN, =, >, <).
*  Scalar subqueries return one value (great for comparing against AVG/SUM/MIN/MAX).
*  Derived tables (in FROM) act like temporary tables. Must have an alias.
*  Repeated subqueries = bad readability -> use CTEs instead.
*/