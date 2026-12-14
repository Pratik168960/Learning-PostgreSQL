/*          LECTURE 5: SQL JOINS

THE GOAL:
*  Understand why joins exist (normalized data lives in separate tables).
*  Master all 5 join types: INNER, LEFT, RIGHT, FULL OUTER, CROSS.
*  Solve real problems: "find rows with NO match" and multi-table reports.
*  Join a table to itself (self join).

CORE CONCEPTS:

1. Why joins exist:
    *  Normalization = store each fact once. Orders table keeps only customer_id,
       not the customer's name/email (that lives in customers table).
    *  A JOIN recombines the tables at query time using a join condition,
       usually foreign_key = primary_key.
    *  Table aliases (o, e, c) keep queries short and avoid ambiguous column names.

2. The 5 join types (left table = orders, right table = employees):
    *  INNER JOIN      -> only matching rows. Web orders (NULL employee_id) drop out.
    *  LEFT JOIN       -> ALL left rows + matched right data (NULL if no match).
    *  RIGHT JOIN      -> ALL right rows + matched left data (NULL if no match).
    *  FULL OUTER JOIN -> ALL rows from both sides (NULL wherever no match).
    *  CROSS JOIN      -> every left row × every right row. No ON condition.
                         4 departments × 9 categories = 36 rows (Cartesian product).

3. LEFT vs RIGHT in practice:
    *  RIGHT JOIN is rarely used. Developers flip the table order and use LEFT JOIN
       instead - it reads more naturally ("give me all orders, plus employee info").
    *  A RIGHT JOIN b ON ... = B LEFT JOIN a ON ... (same result, cleaner reading).

4. The "find NO match" pattern (interview favorite):
    *  LEFT JOIN + WHERE right_table.key IS NULL
    *  Example: customers with no orders, orders with no payment.
    *  Why it works: LEFT JOIN keeps unmatched left rows with NULL on the right.
       Filtering IS NULL keeps exactly those unmatched rows.
    *  WARNING: putting the condition in WHERE vs ON changes the result.
       WHERE right.col IS NULL after LEFT JOIN = "no match" filter (correct here).

5. Multi-table joins:
    *  Chain LEFT JOINs: orders -> order_items -> products -> categories -> customers.
    *  Each ON links the new table to something already in the query.
    *  One order with 3 items produces 3 rows (join "fan-out") - normal behavior.

6. Self join:
    *  A table joined to ITSELF with two aliases (emp and manager_tbl).
    *  Use case: employee -> manager, customer -> referrer, category -> parent.
    *  LEFT JOIN so employees without a manager (NULL manager_id) still appear.

7. NULL after a join:
    *  NULL in joined columns means "no matching row", not missing data.
    *  COALESCE can replace it: COALESCE(e.first_name, 'Web Order') AS processed_by.

QUICK RECAP:
*  INNER = only matches. LEFT = all left + matches. RIGHT = all right + matches.
*  FULL OUTER = everything. CROSS = every combination.
*  "No match" pattern: LEFT JOIN + WHERE right.key IS NULL.
*  Self join = same table, two aliases.
*  Prefer LEFT JOIN over RIGHT JOIN (flip tables instead).
*/