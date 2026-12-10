-- LECTURE 2 (PART 2): DDL PRACTICE - Data Definition Language
-- Run queries one by one (select query -> Ctrl+E Ctrl+E)

-- 1. DEPARTMENTS
-- The "parent" table. Created first because employees will point to it
-- (a foreign key needs its parent to exist).

CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,   -- auto number, unique + not null
    department_name VARCHAR(50) NOT NULL
);

-- Seed a few rows (INSERT is officially the next lecture - we just
-- need real departments so foreign keys have something to point at)
INSERT INTO departments (department_name)
VALUES ('Sales'), ('Support'), ('Warehouse');

-- Manual id is also allowed - SERIAL still manages future numbers itself
INSERT INTO departments (department_id, department_name)
VALUES (4, 'Tech');

SELECT * FROM departments;

-- 2. EMPLOYEES
--  Every column = datatype + constraints = rules.

CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    phone           VARCHAR(20),                 -- nullable on purpose
    bio             TEXT,                        -- long text, no length limit
    job_title       VARCHAR(50)  NOT NULL,
    salary          INT          NOT NULL CHECK (salary > 0),
    is_active       BOOLEAN      NOT NULL DEFAULT TRUE,
    hire_date       DATE         NOT NULL,
    last_login      TIMESTAMP,                   -- date + time, nullable
    employee_status VARCHAR(20)  NOT NULL DEFAULT 'active'
                    CHECK (employee_status IN ('active', 'on_leave', 'terminated')),
    created_at      TIMESTAMP    NOT NULL DEFAULT now(),
    department_id   INT REFERENCES departments(department_id),  -- Foreign Key to parent
    manager_id      INT REFERENCES employees(employee_id)       -- self-referential foreign key or a recursive foreign key
);

-- Seed 8 employees (same people the course uses in later lectures)
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary, manager_id, hire_date) VALUES
    ('Priya',  'Nair',      'priya.nair@techbazaar.com',      1, 'Sales Representative', 62000, 1,    '2020-06-15'),
    ('Robert', 'Chen',      'robert.chen@techbazaar.com',     1, 'Sales Representative', 50000, 1,    '2024-01-01'),
    ('Marcus', 'Webb',      'marcus.webb@techbazaar.com',     1, 'Sales Representative', 58000, 1,    '2021-09-01'),
    ('Elena',  'Garcia',    'elena.garcia@techbazaar.com',    1, 'Senior Sales Rep',     68000, 1,    '2019-11-20'),
    ('James',  'Okafor',    'james.okafor@techbazaar.com',    2, 'Support Lead',         72000, NULL, '2018-05-10'),
    ('Lily',   'Zhang',     'lily.zhang@techbazaar.com',      2, 'Support Agent',        48000, 5,    '2022-02-14'),
    ('Diego',  'Fernandez', 'diego.fernandez@techbazaar.com', 2, 'Support Agent',        46000, 5,    '2023-01-09'),
    ('Sara',   'Osei',      'sara.osei@techbazaar.com',       4, 'Warehouse Lead',       55000, NULL, '2020-08-23');

SELECT * FROM employees;

-- 3. ALTER TABLE - change the structure after data exists

-- ADD a column. NOT NULL on existing rows needs a DEFAULT,
-- otherwise old rows would break the rule (video uses 'N/A')
ALTER TABLE employees
ADD COLUMN internal_note VARCHAR(100) NOT NULL DEFAULT 'N/A';

SELECT * FROM employees;   -- every old row got 'N/A' automatically

-- RENAME the column
ALTER TABLE employees
RENAME COLUMN internal_note TO hr_note;

-- DROP the column (column + its data gone, table stays)
ALTER TABLE employees
DROP COLUMN hr_note;

SELECT * FROM employees;   -- back to normal

-- 4. EXPERIMENT ZONE - break the rules on purpose
-- Uncomment ONE query, run it, read the error, comment it back.
-- The error tells you which constraint protected the table.

-- E1: UNIQUE - Priya's email already exists
-- INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date)
-- VALUES ('Duplicate', 'Person', 'priya.nair@techbazaar.com', 'Intern', 30000, '2024-05-01');

-- E2: CHECK - salary must be greater than 0
-- INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date)
-- VALUES ('Negative', 'Salary', 'neg@techbazaar.com', 'Intern', -5000, '2024-05-01');

-- E3: CHECK IN - 'sleeping' is not an allowed status
-- INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date, employee_status)
-- VALUES ('Lazy', 'Person', 'lazy@techbazaar.com', 'Intern', 30000, '2024-05-01', 'sleeping');

-- E4: FOREIGN KEY - department 99 does not exist
-- INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date, department_id)
-- VALUES ('Ghost', 'Dept', 'ghost@techbazaar.com', 'Intern', 30000, '2024-05-01', 99);

-- E5: NOT NULL - first_name is missing
-- INSERT INTO employees (last_name, email, job_title, salary, hire_date)
-- VALUES ('NoName', 'noname@techbazaar.com', 'Intern', 30000, '2024-05-01');

-- 5. Know these too (do NOT run on our tables right now)
-- DROP TABLE table_name;      -> structure + data, everything gone
-- TRUNCATE TABLE table_name;  -> structure stays, all rows deleted instantly