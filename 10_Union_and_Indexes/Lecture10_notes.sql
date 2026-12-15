/*          LECTURE 10: UNION, UNION ALL AND INDEXES (COURSE OUTRO)

THE GOAL:
*  Combine result sets of two queries with UNION / UNION ALL.
*  Know the rules: same column count, compatible types, duplicate handling.
*  Create an index and understand what it does and when Postgres uses it.

CORE CONCEPTS:

1. UNION vs UNION ALL:
    *  UNION     -> stacks two results and REMOVES duplicate rows
    *  UNION ALL -> stacks two results and KEEPS every row (faster, no dedup work)
    *  Default choice in real code: UNION ALL, unless you truly need unique rows.

2. Rules for set operators:
    *  Both SELECTs must return the SAME number of columns.
    *  Column types must be compatible, matched position by position.
    *  Result column names come from the FIRST SELECT.
    *  Duplicates are judged on the FULL row of selected columns.

3. The hardcoded column trick:
    *  SELECT ..., 'employee' AS role  /  SELECT ..., 'customer' AS role
    *  Keeps rows from different tables distinguishable after stacking.
    *  Also stops UNION from collapsing two different people who share a name.

4. Indexes:
    *  CREATE INDEX idx_customer_email ON customers(email);
    *  An index is a separate sorted structure (B-Tree) that maps
       value -> row location, like a book's index page.
    *  Reads on indexed columns become very fast at scale
       (course demo: ~40-50ms -> under 1ms on 1 million rows).
    *  Cost: INSERT/UPDATE/DELETE get slightly slower (index must be updated)
       and indexes use disk space. Index columns you filter or join on often.
    *  Small table note: on ~20 rows Postgres may still pick Seq Scan
       because it is cheaper. Indexes shine on big tables.

5. What you now have (full course map):
    *  DDL (structure) -> DML (data) -> DQL (reading/filtering)
    *  Joins -> Aggregation -> Subqueries -> CTEs -> Window functions
    *  Set operations -> Indexes
    *  Next real step: connect this database from Node.js with the 'pg' library.
       The connection string from Lecture 2 comes back there!

QUICK RECAP:
*  UNION removes duplicates, UNION ALL keeps them (and is faster).
*  Same column count and order on both sides of UNION.
*  Hardcoded role column keeps stacked rows distinguishable.
*  Index = sorted lookup structure: fast reads, slightly slower writes.
*/