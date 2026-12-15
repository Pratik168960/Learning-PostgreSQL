/*          LECTURE 9: WINDOW FUNCTIONS

THE GOAL:
*  Calculate aggregates WITHOUT collapsing rows (the GROUP BY limitation).
*  Use PARTITION BY to define the group each row's calculation sees.
*  Rank rows with ROW_NUMBER, RANK and DENSE_RANK.

CORE CONCEPTS:

1. The problem GROUP BY has:
    *  GROUP BY category_id gives one row per category.
    *  Individual product rows disappear - you cannot show a product row
       AND its category total in the same result.
    *  Window functions solve exactly this.

2. Window function syntax:
    *  AGGREGATE(...) OVER ( ... )
    *  OVER (PARTITION BY category_id) -> calculation runs per category,
       but every original row stays in the output.
    *  OVER () with nothing inside -> one partition = the whole table.
    *  OVER (ORDER BY ...) -> needed by ranking functions.

3. Window vs GROUP BY (interview favorite):
    *  GROUP BY: rows collapse into one row per group.
    *  Window: rows stay, an extra column with the group-level value is added.
    *  Use GROUP BY for pure summaries. Use windows when you need
       detail rows AND summary values together.

4. Ranking functions (ORDER BY inside OVER):
    *  ROW_NUMBER() -> 1,2,3,4... always unique, ties broken arbitrarily
    *  RANK()       -> ties share a rank, next number skips (1,2,2,4)
    *  DENSE_RANK() -> ties share a rank, next number does not skip (1,2,2,3)
    *  Find two products with the same price in the output to see the difference.

5. PARTITION BY + ORDER BY together (pattern for later):
    *  ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY price DESC)
    *  = rank products inside each category separately.
    *  Classic interview uses: "top 3 products per category",
       "latest order per customer", "second highest salary per department".

QUICK RECAP:
*  Window = aggregate that does not collapse rows.
*  PARTITION BY = group for calculation only.
*  OVER () = the whole table is one group.
*  ROW_NUMBER unique, RANK skips after ties, DENSE_RANK does not skip.
*/