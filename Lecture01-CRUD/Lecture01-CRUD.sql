-- =========================================================
-- WorkingWithMySQL
-- Lecture 01: CRUD Operations
-- Tool: MySQL Workbench 8.0 CE
-- =========================================================

-- A database is a container for related tables.
-- Create a database for today's practical.
CREATE DATABASE lec01_crud;

-- Select the database so the following commands run inside it.
USE lec01_crud;

-- ---------------------------------------------------------
-- 1. CREATE TABLE
-- ---------------------------------------------------------
-- CREATE TABLE creates a new table.
-- Each column has a name and a data type.
-- student_id is the Primary Key: it uniquely identifies a row.

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    age INT,
    city VARCHAR(50)
);

-- View the table structure.
DESCRIBE students;

-- ---------------------------------------------------------
-- 2. INSERT (Create records)
-- ---------------------------------------------------------
-- INSERT INTO adds new rows to a table.
-- It is good practice to mention the column names.

INSERT INTO students (student_name, email, age, city)
VALUES
    ('Ali Khan', 'ali@example.com', 20, 'Karachi'),
    ('Sara Ahmed', 'sara@example.com', 21, 'Lahore'),
    ('Hamza Malik', 'hamza@example.com', 19, 'Islamabad');

-- Read all records to verify the inserted data.
SELECT * FROM students;

-- Insert one more record.
INSERT INTO students (student_name, email, age, city)
VALUES ('Ayesha Noor', 'ayesha@example.com', 22, 'Karachi');

-- ---------------------------------------------------------
-- 3. SELECT (Read records)
-- ---------------------------------------------------------
-- SELECT * retrieves all columns and rows.
SELECT * FROM students;

-- Retrieve selected columns only.
SELECT student_name, city FROM students;

-- WHERE filters rows according to a condition.
SELECT * FROM students
WHERE city = 'Karachi';

-- ---------------------------------------------------------
-- 4. UPDATE (Modify records)
-- ---------------------------------------------------------
-- Always use a WHERE condition when you intend to update
-- specific records. Without WHERE, every row is updated.

UPDATE students
SET city = 'Hyderabad'
WHERE student_id = 1;

-- Update more than one column in the same record.
UPDATE students
SET age = 23, city = 'Karachi'
WHERE student_id = 2;

-- UPDATE ALL: affects every row because there is no WHERE.
-- Run this only when you intentionally want to change all rows.
-- UPDATE students
-- SET city = 'Unknown';

-- ---------------------------------------------------------
-- 5. DELETE (Remove records)
-- ---------------------------------------------------------
-- DELETE with WHERE removes only the matching row(s).
DELETE FROM students
WHERE student_id = 4;

-- DELETE ALL: removes every row, but keeps the table structure.
-- This is destructive. Keep it commented unless you mean it.
-- DELETE FROM students;

-- ---------------------------------------------------------
-- 6. TRUNCATE TABLE
-- ---------------------------------------------------------
-- TRUNCATE removes all rows and keeps the table structure.
-- It is commonly used to empty a table quickly.
-- It resets AUTO_INCREMENT in MySQL.
-- This is destructive. Keep it commented unless required.
-- TRUNCATE TABLE students;

-- Difference:
-- DELETE FROM students;       -- removes rows; WHERE can be used
-- TRUNCATE TABLE students;    -- removes all rows; no WHERE clause

-- ---------------------------------------------------------
-- 7. DROP TABLE
-- ---------------------------------------------------------
-- DROP TABLE removes the complete table, including its structure.
-- This is destructive. Keep it commented unless required.
-- DROP TABLE students;

-- ---------------------------------------------------------
-- 8. DROP DATABASE
-- ---------------------------------------------------------
-- DROP DATABASE removes the database and all its tables.
-- This is extremely destructive. Keep it commented unless required.
-- DROP DATABASE lec01_crud;

-- ---------------------------------------------------------
-- 9. SAFE UPDATE MODE (MySQL Workbench)
-- ---------------------------------------------------------
-- Workbench may block UPDATE or DELETE statements that do not
-- use a key column in the WHERE condition.
-- Prefer a specific WHERE condition instead of disabling safety.
--
-- Check the current session setting:
SELECT @@SQL_SAFE_UPDATES;

-- Turn Safe Updates OFF for this connection/session:
-- SET SQL_SAFE_UPDATES = 0;
--
-- Turn Safe Updates ON again:
-- SET SQL_SAFE_UPDATES = 1;
--
-- Workbench preference:
-- Edit > Preferences > SQL Editor > Safe Updates
-- Changing this preference may require reconnecting.
--
-- ---------------------------------------------------------
-- 10. FINAL CHECK
-- ---------------------------------------------------------
SELECT * FROM students;
