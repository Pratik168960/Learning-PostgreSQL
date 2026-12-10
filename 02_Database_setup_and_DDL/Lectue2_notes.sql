/*          
        LECTURE 2 (PART 1): POSTGRESQL SETUP WITH DOCKER
            (Database Setup and Connection)

THE GOAL:
*  Run PostgreSQL 18 inside a Docker container.
*  Understand every part of the docker run command.
*  Enter psql (the Postgres terminal) and create database.

CORE CONCEPTS:

1. Why Docker and not a direct install?
    *  Docker runs software in an isolated box called a CONTAINER.
    *  Image = the recipe/installer (postgres:18), Container = the running instance.
    *  Benefits: no messy system install, exact same version as the course,
       delete the container and your system is clean again.

2. The docker run command (run in PowerShell, NOT inside psql):
    *  docker run -d --name sql_cc -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgres:18
         -d                        -> detached (runs in background)
         --name sql_cc             -> name of our container
         -e POSTGRES_PASSWORD=...  -> sets the password for the default user
         -p 5432:5432              -> Windows localhost:5432 -> container's 5432
         postgres:18               -> image name : version tag

3. Client-Server picture:
    *  Postgres SERVER runs inside the container, listening on port 5432.
    *  psql, VS Code, and later our Node.js app are all CLIENTS.
    *  Because of -p, every client on this laptop connects via localhost:5432.
       (Same idea as mongodb://localhost:27017 from the backend series.)

4. Entering psql:
    *  docker exec -it sql_cc psql -U postgres
         exec -it     -> run a command INSIDE the running container, interactively
         psql         -> the official Postgres terminal client (like mongosh)
         -U postgres  -> log in as the default superuser "postgres"
    *  Prompt changes to postgres=#  -> we are inside the server now.

5. Creating our database:
    *  CREATE DATABASE chaicode_ecom_db;
    *  Every SQL statement ends with a semicolon ; (psql waits until it sees one).
    *  Backslash commands (\l, \c...) are psql shortcuts - no semicolon needed.

6. psql survival kit (MongoDB mapping for memory):
    *  \l                    -> list databases        (show dbs)
    *  \c database_name      -> switch database       (use dbname)
    *  \dt                   -> list tables           (show collections)
    *  \d table_name         -> describe a table's structure
    *  \q                    -> quit psql
    *  SELECT version();     -> first real query, shows PostgreSQL 18.x

7. Container lifecycle (IMPORTANT):
    *  docker ps             -> see running containers
    *  docker stop sql_cc   -> stop it (data is SAFE)
    *  docker start sql_cc  -> start it again tomorrow (data still there)
    *  docker rm -f sql_cc  -> DELETE the container = DATA GONE. Avoid for now!
       (We have no volume mount yet - production-safe persistence comes later.)

QUICK RECAP:
*  Image = recipe, container = running dish.
*  -p 5432:5432 is the bridge between Windows and the container.
*  psql is to Postgres what mongosh was to MongoDB.
*  SQL ends with ; , psql shortcuts start with \ .
*  stop/start = safe, rm = data loss.
*/


/*          LECTURE 2 (PART 1B): CONNECTING VS CODE TO POSTGRES
            (Setup chapter - right after the psql section)

THE GOAL:
*  Turn VS Code itself into a Postgres CLIENT - write .sql files, run them,
   see results without leaving the editor.
*  Understand every connection setting (these exact values return in Node.js later).

CORE CONCEPTS:

1. Why connect the editor at all?
    *  psql is great for quick commands, but real work = longer queries in files.
    *  With the extension, the flow becomes:
       write query -> press run -> results in a side panel.
    *  Remember Lecture 1: psql, VS Code, our future Node app - ALL are just clients.
       The server is the same one running inside the Docker container.

2. Extensions used:
    *  SQLTools                              -> the base client UI in VS Code
    *  SQLTools PostgreSQL/Cockroach Driver  -> teaches SQLTools the Postgres dialect
    *  Base extension alone cannot connect - the driver is mandatory.

3. Connection settings (mirror of our docker run flags):
    *  Host: localhost            -> server is on this laptop
    *  Port: 5432                 -> from -p 5432:5432
    *  Database: chaicode_ecom_db -> created via CREATE DATABASE in psql
    *  Username: postgres         -> default superuser
    *  Password: postgres         -> from -e POSTGRES_PASSWORD=postgres

4. The connection string (BIG for later):
    *  postgresql://postgres:postgres@localhost:5432/chaicode_ecom_db
    *  Format: postgresql://USER:PASSWORD@HOST:PORT/DATABASE
    *  This exact string is what the 'pg' library in Node.js will use -
       same role as MONGODB_URI played in the backend series. It will live in .env.

5. First query from VS Code:
    *  SELECT current_database(), version();
    *  Result shows chaicode_ecom_db + PostgreSQL 18.x
    *  This proves the full pipeline: editor -> driver -> localhost:5432 -> container -> server.

QUICK RECAP:
*  VS Code + SQLTools + driver = one more Postgres client.
*  Connection settings = docker run flags in disguise.
*  One connection string will later connect our Express backend too.
*/



/*          
            LECTURE 2 (PART 2): DDL - DATA DEFINITION LANGUAGE

THE GOAL:
*  Create tables with proper data types and constraints (the table's RULES).
*  Understand every constraint by BREAKING it and reading the error.
*  Modify a live table safely with ALTER TABLE.

CORE CONCEPTS:

1. DDL vs DML (house analogy):
    *  DDL = building/renovating the house  (CREATE, ALTER, DROP, TRUNCATE)
    *  DML = moving furniture in/out       (INSERT, UPDATE, DELETE - next lecture)
    *  DDL changes the STRUCTURE, DML changes the DATA inside it.

2. Anatomy of CREATE TABLE:
    *  CREATE TABLE name ( column_name DATATYPE CONSTRAINTS, ... );
    *  Order matters: parent tables first (departments), then children (employees),
       because a REFERENCES target must already exist.

3. Data types used in the video:
    *  SERIAL      -> auto-incrementing integer, perfect for ids
    *  INT         -> whole numbers (salary, quantity)
    *  VARCHAR(n)  -> text with a max length n (names, emails)
    *  TEXT        -> unlimited-length text (bio, notes)
    *  BOOLEAN     -> TRUE / FALSE
    *  DATE        -> only date (hire_date)
    *  TIMESTAMP   -> date + time (last_login, created_at)
    *  (NUMERIC(10,2) for exact money values comes later with the products table)

4. Constraints = rules the database ENFORCES (nobody can bypass them):
    *  PRIMARY KEY -> identity of the row = NOT NULL + UNIQUE together
    *  NOT NULL    -> value is required
    *  UNIQUE      -> no duplicates allowed (email)
    *  CHECK       -> custom condition (salary > 0, status IN allowed list)
    *  DEFAULT     -> fallback value when none is given (TRUE, 'active', now())
    *  REFERENCES  -> FOREIGN KEY: value must exist in the parent table
    *  Self FK: manager_id references employees(employee_id) - a row pointing
       to another row in the SAME table (manager is also an employee).

5. Mongoose -> SQL mapping (connect with the backend series!):
    *  new Schema({...})        -> CREATE TABLE
    *  required: true           -> NOT NULL
    *  unique: true             -> UNIQUE
    *  enum: ['a','b']          -> CHECK (col IN ('a','b'))
    *  default: value           -> DEFAULT value
    *  ObjectId + ref: 'User'   -> INT REFERENCES users(id)
    *  auto _id (ObjectId)      -> SERIAL PRIMARY KEY (auto number)
    *  Same modelling brain, different syntax.

6. ALTER TABLE on a table that already has data:
    *  ADD COLUMN internal_note VARCHAR(100) NOT NULL DEFAULT 'N/A';
       -> NOT NULL + existing rows = must give DEFAULT, else old rows break the rule
    *  RENAME COLUMN old TO new;   -> rename only, data untouched
    *  DROP COLUMN name;           -> column AND its data gone, table stays

7. The dangerous trio (interview favourite):
    *  DROP TABLE     -> DDL: structure + data gone
    *  TRUNCATE TABLE -> DDL: structure stays, ALL rows wiped instantly
    *  DELETE FROM    -> DML: rows removed (can use WHERE) - next lecture

QUICK RECAP:
*  DDL = structure, DML = data.
*  Every column = datatype + constraints. Constraints are enforced by the DB itself.
*  PRIMARY KEY = NOT NULL + UNIQUE. FOREIGN KEY = link to a parent table.
*  Parent table first, child table after.
*  Breaking rules on purpose (Experiment Zone) is the fastest way to learn them.
*/