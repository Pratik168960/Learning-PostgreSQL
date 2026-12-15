# 🐘 Learning PostgreSQL - The Complete Journey

Welcome to my PostgreSQL learning repository! This repo documents my complete journey of learning SQL and PostgreSQL from scratch, following the **Complete SQL course with Practice Labs** by Chai aur Code (taught by Shubham Waje on Hitesh Choudhary's channel).

## 🎯 About This Repository

This repository is my personal code vault and portfolio for relational databases. Every lecture has its own numbered folder containing easy-to-understand notes and runnable practice queries, all executed against a real PostgreSQL 18 server running inside Docker. It demonstrates my progression from "what is a database" to writing multi-table reports with CTEs and window functions.

## 🛠️ Tech Stack & Tools Mastered

- **Database:** PostgreSQL 18 (running in a Docker container)
- **Language:** SQL — DDL, DML, DQL and the PostgreSQL dialect
- **Clients:** psql terminal, VS Code with SQLTools + PostgreSQL driver
- **Infrastructure:** Docker (containerized database, port mapping, lifecycle)
- **Practice:** Chai SQLab interactive labs (sql.chaicode.com)

## 🧠 Key Concepts Covered

- **Database Fundamentals:** client-server model, persistent storage vs RAM, CRUD, DBMS vs RDBMS, SQL as a declarative language
- **DDL:** CREATE / ALTER / DROP TABLE, data types, constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, DEFAULT, NOT NULL), self-referencing foreign keys
- **DML:** INSERT / UPDATE / DELETE, ON DELETE CASCADE, NULL handling with IS NULL
- **DQL:** WHERE filters, AND / OR / NOT, BETWEEN, IN, LIKE, COALESCE, ORDER BY, LIMIT + OFFSET pagination
- **Joins:** INNER, LEFT, RIGHT, FULL OUTER, CROSS, self joins, multi-table reports, the "find rows with no match" pattern
- **Aggregation:** COUNT / SUM / AVG / MIN / MAX, GROUP BY, HAVING vs WHERE
- **Advanced Queries:** subqueries (WHERE, scalar, derived tables), CTEs (single, chained, reusable), window functions (PARTITION BY, ROW_NUMBER, RANK, DENSE_RANK)
- **Set Operations & Performance:** UNION vs UNION ALL, B-Tree indexes, EXPLAIN ANALYZE
- **Database Modelling:** a normalized e-commerce schema (categories, products, customers, orders, order_items, payments) with intentional NULLs and edge-case rows for realistic querying

## 📁 Repository Structure

```text
Learning-PostgreSQL/
├── 01_Intro/                    # why databases exist, SQL basics, course roadmap
├── 02_Database_setup_and_DDL/   # Docker setup, VS Code connection, CREATE TABLE + constraints
├── 03_DML/                      # e-commerce schema setup, INSERT/UPDATE/DELETE, CASCADE
├── 04_DQL/                      # SELECT, WHERE, LIKE, COALESCE, ORDER BY, pagination
├── 05_SQL_joins/                # all 5 join types, self join, multi-table reports
├── 06_SQL_Aggregate_functions/  # aggregate functions, GROUP BY, HAVING
├── 07_SQL_subqueries/           # subqueries in WHERE, scalar subqueries, derived tables
├── 08_CTE/                      # common table expressions, chained and reusable CTEs
├── 09_Window_functions/         # PARTITION BY, ROW_NUMBER, RANK, DENSE_RANK
├── 10_Union_and_Indexes/        # UNION vs UNION ALL, B-Tree indexes
└── README.md
```

Each folder contains a `LectureN_notes.sql` file (concept notes written as comments) and practice `.sql` files with every query from the lecture, explained line by line.

## 💻 How to Run Everything

1. **Start the database** (PowerShell):

```bash
docker run -d --name sql_cc -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgres:18
```

2. **Create the course database** (psql):

```bash
docker exec -it sql_cc psql -U postgres
```

```sql
CREATE DATABASE chaicode_ecom_db;
```

3. **Connect VS Code:** install SQLTools + SQLTools PostgreSQL driver, then add a connection with host `localhost`, port `5432`, database `chaicode_ecom_db`, user `postgres`, password `postgres`.

4. **Run files in order:** open any `.sql` file, select a query and run it (`Ctrl+E Ctrl+E`). Run `03_DML/dml_setup.sql` once before the practice files of lectures 3 to 10.


## 🙏 Acknowledgments

A massive thank you to [Hitesh Choudhary](https://github.com/hiteshchoudhary) sir and [Shubham Waje](https://github.com/wajeshubham) sir, for teaching SQL the way it is actually used in production.