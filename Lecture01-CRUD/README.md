# WorkingWithMySQL — Lecture 01 Notes
## Introduction to Databases and MySQL

**Practical environment:** MySQL Server with MySQL Workbench 8.0 CE

---

## 1. What is Data?

Data means raw facts or values. Examples:

- A student's name: Ali
- Age: 20
- City: Karachi
- Course fee: 15000

When data is organised and given context, it becomes useful information. For example, a college's student records help the administration manage admissions and classes.

## 2. What is a Database?

A **database** is an organised collection of related data that can be stored, accessed, managed and updated.

**Example:** A college database may store students, courses, teachers, fees and attendance records.

Why use a database?
- To store a large amount of data in an organised way.
- To search and retrieve data quickly.
- To insert, update and delete records.
- To reduce unnecessary duplication.
- To manage data consistently and securely.

## 3. Types of Databases

Databases can be classified in different ways. These are common database models/types:

### 3.1 Hierarchical Database
Data is organised like a tree: one parent can have multiple child records. A child generally has one parent.

**Example:** A company structure where one department contains several teams.

### 3.2 Network Database
Data is organised as connected records. A record can have multiple relationships, including multiple parent records.

**Example:** A student may be connected to several courses, and each course may have several students.

### 3.3 Relational Database
Data is organised into tables made of rows and columns. Tables can be related through keys.

**Examples:** MySQL, PostgreSQL, Microsoft SQL Server, Oracle Database and SQLite.

**This is the model we are learning in this course.**

### 3.4 Object-Oriented Database
Data is stored as objects, similar to the objects used in object-oriented programming. Objects can contain data and behaviour.

### 3.5 Document Database
Data is stored as documents, commonly in JSON-like formats. Documents do not have to follow one fixed table structure.

**Example:** MongoDB.

### 3.6 Key-Value Database
Data is stored as pairs: a key and its associated value.

**Example:** Redis is commonly used for caching and fast data access.

### 3.7 Graph Database
Data is represented as nodes and relationships (edges). It is useful when connections between items are important.

**Example:** A social network showing people and their friendships.

### 3.8 Time-Series Database
Designed for data recorded over time, such as temperature readings, server metrics or sensor measurements.

> Note: These categories are not all mutually exclusive. Databases may also be classified by deployment, purpose or architecture, such as centralized, distributed, cloud and in-memory databases.

## 4. What is a DBMS?

**DBMS** stands for **Database Management System**.

It is software that allows users and applications to create, store, retrieve, update and manage databases.

In simple words: a database is where the data is organised; a DBMS is the software used to manage it.

Examples include database management systems such as MySQL, Microsoft SQL Server, Oracle Database and PostgreSQL.

## 5. What is an RDBMS?

**RDBMS** stands for **Relational Database Management System**.

It is a type of DBMS that manages data using the relational model: tables made of rows and columns, with relationships between tables.

Examples: MySQL, PostgreSQL, Microsoft SQL Server and Oracle Database.

**DBMS vs RDBMS**
- DBMS is the broader term for software that manages databases.
- RDBMS is a category of DBMS based on the relational model.
- In an RDBMS, tables can be connected using keys and relationships.

## 6. What is MySQL?

**MySQL** is a popular relational database management system (RDBMS). It stores data in tables and uses SQL to work with that data.

It is commonly used in websites, business applications, content management systems and many backend systems.

## 7. What is SQL?

**SQL** stands for **Structured Query Language**.

It is the language used to communicate with relational databases.

We write SQL statements to:
- Create databases and tables.
- Insert new records.
- Read/search records.
- Update existing records.
- Delete records.

Example:

```sql
SELECT * FROM students;
```

This asks the database to return all columns and rows from the `students` table.

## 8. Database Terms

### Database
A container that holds related database objects, such as tables.

### Table
A structure inside a relational database that stores related data in rows and columns.

Example: `Students`

### Column / Field
A vertical part of a table that defines one type of information.

Examples: `student_id`, `student_name`, `age`, `city`.

Each column has a name and a data type.

### Row / Record
A horizontal entry in a table. One row contains the values for one record.

Example: one student's complete record.

### Primary Key (PK)
A column (or combination of columns) that uniquely identifies each row in a table.

Important points:
- Primary Key values must be unique.
- A Primary Key cannot contain `NULL`.
- A table has one Primary Key constraint; it can be made from one or multiple columns.

Example: `student_id` can identify each student.

### Data Type
A data type defines what kind of value a column can store.

Common beginner-level MySQL data types:

| Data type | Purpose | Example |
|---|---|---|
| `INT` | Whole numbers | `20` |
| `VARCHAR(100)` | Variable-length text, up to 100 characters | `'Ali Khan'` |
| `CHAR(5)` | Fixed-length text | `'A102'` |
| `TEXT` | Longer text | A description |
| `DATE` | Date | `'2026-12-18'` |
| `TIME` | Time | `'14:30:00'` |
| `DATETIME` | Date and time | `'2026-12-18 14:30:00'` |
| `DECIMAL(10,2)` | Exact decimal values, useful for money | `15000.50` |
| `BOOLEAN` | True/false style value (MySQL treats it as a tiny integer) | `TRUE` |

### What does VARCHAR mean?

`VARCHAR` means variable-length character string. It is used to store text whose length can vary, up to the limit specified.

For example, `VARCHAR(100)` can store a name of up to 100 characters. It does not mean every value must contain exactly 100 characters.

### What is Length?

For types such as `VARCHAR(100)`, the number in brackets specifies the maximum permitted character length.

For `DECIMAL(10,2)`, `10` is the total number of digits and `2` is the number of digits after the decimal point.

### NULL
`NULL` means a value is missing, unknown or not provided. It is not the same as zero or an empty string.

### SQL Statement Terminator
A semicolon (`;`) is the SQL statement terminator. It marks the end of a statement in MySQL scripts.

Example:

```sql
CREATE DATABASE college_db;
```

## 9. Understanding a Table Model

When creating a table, we decide:

1. **Table name:** What the table represents, such as `Students`.
2. **Column names:** What information we want to store, such as `student_name`.
3. **Data types:** What kind of values each column accepts, such as `VARCHAR(100)` or `INT`.
4. **Length/precision:** The allowed size where applicable.
5. **Constraints:** Rules for the data, such as `PRIMARY KEY` and `NOT NULL`.

Example:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    age INT
);
```

- `student_id`: unique identifier for each student.
- `INT`: stores a whole number.
- `PRIMARY KEY`: makes the ID unique and not NULL.
- `AUTO_INCREMENT`: MySQL generates the next ID automatically when a row is inserted without an ID.
- `student_name`: stores text up to 100 characters.
- `NOT NULL`: requires a value for this column.

## 10. What is a Database Server?

A **server** is a computer or software service that provides resources or services to other programs (clients).

A **database server** runs database software, listens for database requests and processes queries. Applications and tools connect to it to work with data.

In our setup:
- **MySQL Server** is the database service that stores and manages databases.
- **MySQL Workbench** is a graphical client application used to connect to MySQL Server, write SQL queries and view database objects.

Workbench is not the database server itself.

## 11. What is XAMPP?

**XAMPP** is a local web-development package. Its name refers to:
- **X** — Cross-platform
- **A** — Apache
- **M** — MariaDB (historically MySQL was used in the name)
- **P** — PHP
- **P** — Perl

It commonly provides:
- **Apache:** web server.
- **MariaDB:** relational database server; a MySQL-compatible database system.
- **PHP:** server-side programming language.
- **Perl:** programming language.

XAMPP is often used to run PHP websites locally on a computer. It is a package of tools, not a database language.

**Important for this course:** We are using MySQL Workbench 8.0 CE to connect to a MySQL Server. Workbench and XAMPP are different tools. Workbench does not itself install or run MySQL Server.

## 12. MySQL Workbench 8.0 CE

MySQL Workbench is a graphical tool (GUI) for working with MySQL databases.

We can use it to:
- Connect to a MySQL Server.
- Write and execute SQL queries.
- Create and inspect databases and tables.
- View table data.
- Design database models.

**CE** means Community Edition.

## 13. CRUD Operations

CRUD is a common term for the four basic operations performed on data:

| Letter | Operation | SQL command | Meaning |
|---|---|---|---|
| C | Create | `INSERT` | Add a record |
| R | Read | `SELECT` | Retrieve records |
| U | Update | `UPDATE` | Modify existing records |
| D | Delete | `DELETE` | Remove records |

Note: `CREATE DATABASE` and `CREATE TABLE` are also SQL commands, but in the CRUD acronym, “Create” specifically refers to creating/inserting records.

### INSERT

```sql
INSERT INTO students (student_name, age)
VALUES ('Ali Khan', 20);
```

Adds a new row.

### SELECT

```sql
SELECT * FROM students;
```

Reads records. `*` means all columns.

### UPDATE

```sql
UPDATE students
SET age = 21
WHERE student_id = 1;
```

Changes the age for the row matching the condition.

**Warning:** If `WHERE` is omitted, every row in the table is updated.

### DELETE

```sql
DELETE FROM students
WHERE student_id = 1;
```

Removes the matching row.

**Warning:** If `WHERE` is omitted, all rows are deleted, but the table structure remains.

## 14. DELETE vs TRUNCATE vs DROP

These commands have different purposes:

| Command | What it removes | Table structure remains? |
|---|---|---|
| `DELETE FROM students WHERE ...;` | Matching rows | Yes |
| `DELETE FROM students;` | All rows | Yes |
| `TRUNCATE TABLE students;` | All rows | Yes |
| `DROP TABLE students;` | The complete table | No |
| `DROP DATABASE college_db;` | The database and its objects | No |

Important:
- `DELETE` can use a `WHERE` condition.
- `TRUNCATE` empties the whole table and does not accept a `WHERE` condition.
- In MySQL, `TRUNCATE` resets an `AUTO_INCREMENT` counter.
- `DROP TABLE` removes the table definition as well as its data.
- `DROP DATABASE` removes the database and its tables.
- These destructive commands should be used carefully. Confirm the selected database and target before executing them.

## 15. Safe Update Mode in MySQL Workbench

MySQL Workbench has a setting called **Safe Updates**. It helps prevent accidental mass changes by restricting certain `UPDATE` and `DELETE` statements that do not use a key column appropriately in their `WHERE` condition.

Best practice:
- Use a specific `WHERE` condition.
- Prefer filtering by a Primary Key when changing or deleting one record.
- Run a `SELECT` with the same condition first to confirm the target rows.

Example:

```sql
SELECT * FROM students
WHERE student_id = 1;

UPDATE students
SET city = 'Karachi'
WHERE student_id = 1;
```

You can find the Workbench preference under:

**Edit → Preferences → SQL Editor → Safe Updates**

Workbench may require reconnecting after changing this preference.

For a controlled demonstration in the current connection, MySQL also has a session variable:

```sql
SELECT @@SQL_SAFE_UPDATES;

-- Disable for this session:
SET SQL_SAFE_UPDATES = 0;

-- Enable again:
SET SQL_SAFE_UPDATES = 1;
```

Do not disable safety just to avoid writing a proper `WHERE` condition.

---

## Quick Revision

- **Database:** organised collection of related data.
- **DBMS:** software used to manage databases.
- **RDBMS:** DBMS that uses relational tables.
- **SQL:** language used to communicate with relational databases.
- **Table:** data arranged in rows and columns.
- **Column:** one attribute/field.
- **Row:** one record.
- **Primary Key:** uniquely identifies a row.
- **VARCHAR(n):** variable-length text up to `n` characters.
- **Semicolon (`;`):** ends an SQL statement.
- **MySQL Server:** runs and manages the database.
- **Workbench:** graphical client used to work with MySQL Server.
- **CRUD:** Create, Read, Update, Delete.
