/*          LECTURE 8: CTE - COMMON TABLE EXPRESSIONS

THE GOAL:
*  Replace buried derived tables with named, top-level CTEs.
*  Chain multiple CTEs like steps of a recipe.
*  Reuse one CTE many times inside a single query.

CORE CONCEPTS:

1. What is a CTE?
    *  WITH name AS ( ...query... ) defines a named temporary result set.
    *  The main query after it uses that name like a normal table.
    *  It is NOT stored anywhere - it lives only while the query runs.

2. Syntax:
    *  WITH cte_name AS (
           SELECT ...
       )
       SELECT ... FROM cte_name ...;
    *  Multiple CTEs: separate with commas, do NOT repeat the WITH keyword.
    *  A later CTE can read an earlier CTE (steps build on each other).

3. CTE vs derived table (subquery in FROM):
    *  Same result, different readability.
    *  Derived table: inner query buried in the middle, read inside-out.
    *  CTE: inner query named at the top, read top to bottom like a story.
    *  Debugging is easier: copy the CTE body and run it alone to check it.

4. Reusability:
    *  One CTE can be referenced many times in the main query
       (in FROM, inside SELECT subqueries, in JOINs).
    *  Lecture 7's pain query repeated the same subquery 3 times.
       With a CTE it is written ONCE and used 3 times.

5. Good naming:
    *  Name CTEs after WHAT they hold: category_stats, customer_total, hsc.
    *  A good name makes the main query readable without opening the CTE.

6. When to use CTEs:
    *  Query has more than one level of nesting.
    *  The same subquery appears twice or more.
    *  You build a report step by step (filter -> aggregate -> rank -> final select).

QUICK RECAP:
*  WITH name AS (query) = a named temporary table for one query.
*  Read top to bottom: define steps first, then the final SELECT.
*  Multiple CTEs chain with commas; later ones can use earlier ones.
*  Write once, reuse many times - the fix for copy-paste subqueries.
*/