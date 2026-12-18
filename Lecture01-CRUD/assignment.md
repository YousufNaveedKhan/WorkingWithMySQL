# WorkingWithMySQL — Assignment 01
## Database and Table Operations

**Topic:** CREATE, INSERT, SELECT, UPDATE and DELETE  
**Software:** MySQL Workbench 8.0 CE  
**Submission:** Submit your `.sql` file.
**Deadline:** Monday, 21st Dec, 2026

## Task

Create a database named `college_db`. Inside this database, create the following three tables:

1. `Students`
2. `Courses`
3. `Teachers`

Choose suitable columns and data types for each table. Every table must have its own Primary Key.

### Suggested table structure

You may use the following structure as a guide. You can add sensible extra columns if required.

| Table | Required columns |
|---|---|
| Students | student_id, student_name, email, age, city |
| Courses | course_id, course_name, duration, fee |
| Teachers | teacher_id, teacher_name, email, subject |

**Remember:** Use suitable data types such as `INT`, `VARCHAR(length)` and `DECIMAL(10,2)` where appropriate. Use `AUTO_INCREMENT` for the Primary Key if you have covered it in class.

## Required Operations

### Part A — Database and tables
1. Create the database `college_db`.
2. Select it using `USE college_db;`.
3. Create all three tables: `Students`, `Courses` and `Teachers`.
4. Display each table's structure using `DESCRIBE`.

### Part B — Insert records
1. Insert at least **5 students**.
2. Insert at least **4 courses**.
3. Insert at least **3 teachers**.
4. Use meaningful, realistic sample data.

### Part C — Read records
1. Display all records from each table using `SELECT *`.
2. Display only selected columns from the `Students` table (for example, student name and city).

### Part D — Update records
1. Update the city of one student.
2. Update the fee of one course.
3. Update the subject of one teacher.
4. Use a `WHERE` condition so that only the intended record is updated.

### Part E — Delete records
1. Delete one student using a `WHERE` condition.
2. Delete one course using a `WHERE` condition.
3. Delete one teacher using a `WHERE` condition.

## Important Instructions

- Write SQL commands in a clear order.
- Add comments (`--`) to label each section of your SQL script.
- Use meaningful table and column names.
- Do not use `DROP DATABASE`, `DROP TABLE`, `TRUNCATE TABLE`, `DELETE` without `WHERE`, or `UPDATE` without `WHERE` in your submitted practical unless your instructor specifically asks you to demonstrate them.
- Before running an `UPDATE` or `DELETE`, run a `SELECT` with the same `WHERE` condition to check which row(s) will be affected.
- Save your work as `Assignment01.sql`.

## Submission Checklist

- [ ] Database `college_db` created.
- [ ] All three tables created with Primary Keys.
- [ ] Required records inserted.
- [ ] SELECT queries written.
- [ ] Required UPDATE queries written with WHERE.
- [ ] Required DELETE queries written with WHERE.
- [ ] SQL file saved as `Assignment01.sql`.
