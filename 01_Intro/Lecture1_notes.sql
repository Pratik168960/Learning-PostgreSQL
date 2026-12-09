/*          
      LECTURE 1: INTRODUCTION TO SQL & DATABASES
            (What is SQL?)

THE GOAL:
*  Understand WHY every application needs a database (and not just files or RAM).
*  Learn what Database, DBMS and RDBMS actually mean.
*  Understand what SQL is and how it differs from languages like JavaScript.

CORE CONCEPTS:

1. The Real Problem: Where does data live?
    *  Every app deals with data - users, products, orders, videos, comments.
    *  While the app is running, data sits in RAM. But RAM is VOLATILE -
       app closed or power gone = data gone.
    *  So data must be written to PERSISTENT storage (HDD/SSD) to survive restarts.
    *  During its life, an app constantly Creates, Reads, Updates and Deletes
       this data. That is CRUD.

2. Why not just save everything in plain files (or Excel)?
    *  No rules: nothing stops someone from writing age = "abc" or a negative price.
    *  No teamwork: two people/processes editing the same file at once overwrite
       each other's changes.
    *  No fast searching: to find one customer you must scan the whole file yourself.
    *  We need a system that stores data WITH rules, handles many users at once,
       and answers questions fast. That system is a DBMS.

3. Database vs DBMS vs RDBMS (interview favourites):
    *  Database  = the organized collection of data itself.
    *  DBMS      = the software that manages that data (create/read/update/delete,
                  security, concurrency, crash recovery).
    *  RDBMS     = a DBMS that stores data in TABLES with RELATIONSHIPS between them.
                  Examples: PostgreSQL, MySQL, SQLite, Oracle.

4. The Relational Model: Tables, Rows, Columns
    *  Think of an Excel sheet: Table = sheet, Column = header (name, price),
       Row = one actual record (one product).
    *  Superpower: tables can be LINKED. An orders table stores customer_id,
       which points to a row in the customers table. No duplicate data everywhere.
    *  (These links are called keys - we will use them heavily in the Joins lectures.)

5. What is SQL?
    *  SQL (Structured Query Language) = the language we use to TALK to an RDBMS.
    *  It is DECLARATIVE: you describe WHAT you want, not HOW to get it.
         - JavaScript (imperative): you write the loop, the conditions, the steps.
         - SQL (declarative): "give me all customers from Pune" - the database
           engine figures out the fastest way itself.
    *  Analogy: you tell the waiter WHAT dish you want. You don't go into the
       kitchen and explain HOW to cook it.

6. CRUD mapped to SQL :
    *  Create  ->  INSERT   (like a POST route)
    *  Read    ->  SELECT   (like a GET route)
    *  Update  ->  UPDATE   (like a PUT/PATCH route)
    *  Delete  ->  DELETE   (like a DELETE route)

7. SQL is a standard, databases speak "dialects"
    *  Core SQL (SELECT, INSERT, JOIN...) is almost the same everywhere.
    *  But PostgreSQL, MySQL, SQLite each add small differences of their own
       (extra features, functions, syntax tweaks) - like English accents per region.
    *  Learn once on PostgreSQL -> switching to MySQL later is easy.
    *  This course uses PostgreSQL - free, open-source, and used at massive scale
       in the industry.

QUICK RECAP (one-liners for revision):
*  RAM is volatile, disk is persistent - databases write data to disk.
*  DBMS = software, Database = the data it manages, RDBMS = tables + relationships.
*  SQL is declarative - tell WHAT, not HOW.
*  CRUD = INSERT / SELECT / UPDATE / DELETE.
*  One SQL standard, many dialects - we are learning the PostgreSQL dialect.
*/

-- No executable queries in this lecture (pure theory).