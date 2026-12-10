/*          LECTURE 3: DML - DATA MANIPULATION LANGUAGE

THE GOAL:
*  Add rows with INSERT (single and multiple).
*  Modify rows with UPDATE (with and without WHERE).
*  Remove rows with DELETE and see ON DELETE CASCADE in action.

CORE CONCEPTS:

1. DML vs DDL:
    *  DDL = structure (CREATE, ALTER, DROP, TRUNCATE)
    *  DML = data inside the structure (INSERT, UPDATE, DELETE)

2. INSERT:
    *  INSERT INTO table (col1, col2, ...) VALUES (val1, val2, ...);
    *  Multiple rows: separate value groups with commas.
    *  Columns with DEFAULT or SERIAL do not need to be listed.
    *  Nullable columns (phone, city) can be omitted -> they become NULL.

3. UPDATE:
    *  UPDATE table SET column = value WHERE condition;
    *  WITH WHERE    -> only matching rows change (safe).
    *  WITHOUT WHERE -> EVERY row changes (dangerous).
    *  Calculations work: SET price = price + 100 adds 100 to every row.
    *  Multiple columns: SET col1 = val1, col2 = val2.

4. DELETE:
    *  DELETE FROM table WHERE condition;
    *  WITHOUT WHERE -> every row is deleted.
    *  DELETE keeps the table structure (unlike DROP TABLE).

5. ON DELETE CASCADE (the big concept of this lecture):
    *  order_items and payments have: REFERENCES orders(order_id) ON DELETE CASCADE
    *  Meaning: delete a parent order -> its child rows are deleted automatically.
    *  Without CASCADE, deleting an order that has items would FAIL
       (foreign key protects the child rows).
    *  Other options: ON DELETE SET NULL (child stays, FK becomes NULL),
       ON DELETE RESTRICT (block the delete).

6. NULL handling:
    *  NULL means "missing / unknown", not zero and not empty string.
    *  WHERE phone = NULL  -> WRONG, returns nothing.
    *  WHERE phone IS NULL -> correct way to find missing values.

7. Safety rule (interview favorite):
    *  Before UPDATE/DELETE, run the same WHERE with SELECT first.
    *  Check the rows, then change SELECT to UPDATE/DELETE.
    *  UPDATE/DELETE without WHERE affects the whole table.

QUICK RECAP:
*  INSERT adds, UPDATE changes, DELETE removes.
*  WHERE is the safety belt for UPDATE and DELETE.
*  ON DELETE CASCADE: parent deleted -> children deleted automatically.
*  NULL is checked with IS NULL, never with = NULL.
*/