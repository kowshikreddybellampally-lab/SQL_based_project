# Student Management System (SQL Project)

A beginner-friendly SQL project built with **MySQL**. It demonstrates database creation, table relationships, constraints, sample data, joins, aggregate functions, subqueries, and useful reports.

## Project overview

The database manages:
- Students and their contact details
- Courses offered by the institution
- Student course enrollments and marks

## Database design

- `students`: one row per student
- `courses`: one row per course
- `enrollments`: connects students and courses, and stores marks

A student can enroll in many courses, and a course can have many students. The `enrollments` table handles this many-to-many relationship.

## How to run

1. Install MySQL 8.0+ and open MySQL Workbench or the MySQL command-line client.
2. Open `schema.sql` and execute it to create the database and tables.
3. Execute `sample_data.sql` to insert example records.
4. Execute `queries.sql` to try the practice queries and reports.

You can also run the files in order from a terminal:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < queries.sql
```

## Example questions answered

- Which students are enrolled in each course?
- What is the average mark for each course?
- Which students scored 80 or more?
- How many students are enrolled in each course?
- Which students have not enrolled in any course?

## Files

| File | Purpose |
|---|---|
| `schema.sql` | Creates the database and tables |
| `sample_data.sql` | Inserts sample students, courses, and enrollments |
| `queries.sql` | Demonstrates common SQL queries and reports |

## Concepts covered

DDL, DML, primary keys, foreign keys, UNIQUE, NOT NULL, CHECK constraints, INNER JOIN, LEFT JOIN, GROUP BY, HAVING, ORDER BY, aggregate functions, and subqueries.

---
Created as a basic SQL learning project.