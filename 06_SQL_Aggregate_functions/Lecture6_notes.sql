/*          LECTURE 6: AGGREGATION - GROUP BY AND HAVING

THE GOAL:
*  Collapse many rows into summary numbers with aggregate functions.
*  Split summaries per group with GROUP BY.
*  Filter groups with HAVING (and know how it differs from WHERE).

CORE CONCEPTS:

1. Aggregate functions:
    *  COUNT(*)          -> counts every row
    *  COUNT(column)     -> counts rows where column is NOT NULL
    *  COUNT(DISTINCT c) -> counts unique values of c
    *  SUM(column)       -> total (quantity * unit_price works too)
    *  AVG(column)       -> average. Wrap in ROUND(AVG(x), 2) for clean output
    *  MIN / MAX         -> smallest / largest value
    *  An aggregate query without GROUP BY always returns exactly ONE row.

2. GROUP BY - one row per group:
    *  GROUP BY category_id -> one summary row per category.
    *  Rule: every column in SELECT that is NOT aggregated must appear in GROUP BY.
       (SELECT category_id, COUNT(*) ... GROUP BY category_id -> valid)
    *  Grouping by two columns = finer groups (category + is_active).
    *  GROUP BY works with JOIN: join first to get names, then group.

3. WHERE vs HAVING (interview favorite):
    *  WHERE  filters ROWS before grouping. Cannot use aggregates in WHERE.
    *  HAVING filters GROUPS after grouping. Can use aggregates: HAVING COUNT(*) > 5.
    *  Memory trick: WHERE = individual students, HAVING = whole class sections.

4. Full query execution order (now complete):
    *  FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT
    *  This is why HAVING can see aggregates but WHERE cannot.

5. Combining everything (query 10 pattern):
    *  WHERE manager_id IS NOT NULL   -> drop rows first (unmanaged employees)
    *  GROUP BY department_id         -> one row per department
    *  HAVING COUNT(*) > 1            -> keep only departments with 2+ people
    *  Multiple HAVING conditions join with AND, just like WHERE.

6. Common mistakes:
    *  Forgetting GROUP BY -> error or one collapsed row.
    *  Using WHERE instead of HAVING for aggregate conditions -> error.
    *  Selecting a non-grouped, non-aggregated column -> error in Postgres
       (Postgres is strict here, MySQL older versions were not).

QUICK RECAP:
*  Aggregates collapse rows: COUNT, SUM, AVG, MIN, MAX.
*  COUNT(*) vs COUNT(col): NULL rows are skipped by COUNT(col).
*  GROUP BY = one summary row per group. Non-aggregated SELECT columns must be grouped.
*  WHERE filters rows BEFORE grouping, HAVING filters groups AFTER.
*  Order: FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY, LIMIT.
*/