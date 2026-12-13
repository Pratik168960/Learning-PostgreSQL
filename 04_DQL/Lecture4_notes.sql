/*          LECTURE 4: DQL - DATA QUERY LANGUAGE

THE GOAL:
*  Read data with SELECT (all columns or specific ones).
*  Filter rows with WHERE (conditions, AND/OR/NOT, BETWEEN, IN, LIKE).
*  Handle NULL values with IS NULL and COALESCE.
*  Sort results with ORDER BY and paginate with LIMIT/OFFSET.

CORE CONCEPTS:

1. SELECT basics:
    *  SELECT * FROM table;           -> all columns, all rows
    *  SELECT col1, col2 FROM table;  -> only specific columns
    *  SELECT col AS "Nice Name";     -> alias (rename column in output)
    *  SELECT DISTINCT col;           -> remove duplicate values

2. WHERE - filtering rows:
    *  WHERE price > 200              -> simple condition
    *  WHERE cond1 AND cond2          -> both must be true
    *  WHERE cond1 OR cond2           -> at least one must be true
    *  WHERE NOT condition            -> negate (e.g., NOT is_active)

3. Special WHERE operators:
    *  BETWEEN 120 AND 200            -> inclusive range (>= 120 AND <= 200)
    *  IN (1, 3, 4, 5)                -> matches any value in the list
    *  LIKE '%less%'                  -> pattern matching (% = any characters)
    *  IS NULL / IS NOT NULL          -> check for missing values

4. LIKE patterns:
    *  'Wire%'      -> starts with "Wire"
    *  '%less'      -> ends with "less"
    *  '%less%'     -> contains "less" anywhere
    *  '_at'        -> exactly 3 chars, ends with "at" (_ = one character)

5. NULL handling:
    *  NULL means "missing/unknown", not zero or empty string.
    *  WHERE phone = NULL  -> WRONG (returns nothing)
    *  WHERE phone IS NULL -> correct
    *  COALESCE(phone, 'N/A') -> replace NULL with a default value in output

6. ORDER BY - sorting:
    *  ORDER BY price ASC   -> cheapest first (ASC is default)
    *  ORDER BY price DESC  -> most expensive first
    *  ORDER BY cat DESC, price ASC -> sort by category first, then price within each

7. LIMIT and OFFSET - pagination:
    *  LIMIT 10              -> return only 10 rows
    *  LIMIT 10 OFFSET 20    -> skip 20 rows, then take 10
    *  Page formula: offset = (page_number - 1) * page_size
    *  Example: page 3 with 10 items per page -> OFFSET 20

8. Query execution order (interview favorite):
    *  FROM -> WHERE -> SELECT -> ORDER BY -> LIMIT
    *  This is why you cannot use a SELECT alias in WHERE (it doesn't exist yet).

QUICK RECAP:
*  SELECT reads, WHERE filters, ORDER BY sorts, LIMIT paginates.
*  AND = both, OR = either, NOT = negate.
*  BETWEEN for ranges, IN for lists, LIKE for patterns.
*  NULL is checked with IS NULL, replaced with COALESCE.
*  Pagination: offset = (page - 1) * limit.
*/