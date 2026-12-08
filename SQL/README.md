# SQL Command Sheet

**Beginner to Advanced | Complete Practical Guide**

> **Purpose:** Learning, practice, teaching and interview preparation.

> **Compatibility note:** This guide primarily uses **MySQL** syntax, with some standard SQL concepts. Commands such as `SHOW DATABASES`, `USE`, `LIMIT`, `AUTO_INCREMENT`, `DELIMITER`, `IF()`, and parts of `ALTER TABLE` differ across MySQL, PostgreSQL, SQL Server and Oracle. Check the documentation for the DBMS you are using.

---

## Table of Contents

1. [Introduction to SQL](#1-introduction-to-sql)
2. [SQL Command Categories](#2-sql-command-categories)
3. [Database Management](#3-database-management)
4. [Table Creation and DDL](#4-table-creation-and-ddl)
5. [Insert Data](#5-insert-data)
6. [Retrieve Data (DQL)](#6-retrieve-data-dql)
7. [SQL Operators and Pattern Matching](#7-sql-operators-and-pattern-matching)
8. [Update and Delete](#8-update-and-delete)
9. [Aggregate Functions](#9-aggregate-functions)
10. [GROUP BY and HAVING](#10-group-by-and-having)
11. [Constraints](#11-constraints)
12. [SQL JOINS](#12-sql-joins)
13. [Subqueries](#13-subqueries)
14. [String Functions](#14-string-functions)
15. [Date and Time Functions (MySQL examples)](#15-date-and-time-functions-mysql-examples)
16. [Conditional and NULL Functions](#16-conditional-and-null-functions)
17. [Views](#17-views)
18. [Indexes](#18-indexes)
19. [Transactions (TCL)](#19-transactions-tcl)
20. [Permissions (DCL)](#20-permissions-dcl)
21. [Advanced SQL](#21-advanced-sql)
22. [Logical Query Processing Order](#22-logical-query-processing-order)
23. [Important Differences](#23-important-differences)
24. [Interview and Practical Queries](#24-interview-and-practical-queries)
25. [SQL Best Practices](#25-sql-best-practices)
26. [Learning Roadmap](#26-learning-roadmap)
27. [Student Practice Tasks](#27-student-practice-tasks)
28. [Learning Resources](#28-learning-resources)

---

## 1. Introduction to SQL

**SQL (Structured Query Language)** is used to create, retrieve, manage and manipulate data in relational databases. A **database** is an organized collection of data; a **table** stores data in rows and columns.

**Example `Students` table:** `student_id`, `name`, `age`, `city`, `marks`

| student_id | name  | age | city   | marks |
|-----------:|-------|----:|--------|------:|
| 1          | Rahul | 21  | Indore | 85    |
| 2          | Priya | 22  | Bhopal | 90    |
| 3          | Amit  | 20  | Surat  | 75    |

---

## 2. SQL Command Categories

| Category | Full Form | Commands |
|----------|-----------|----------|
| **DDL** | Data Definition Language | `CREATE`, `ALTER`, `DROP`, `TRUNCATE`, `RENAME` |
| **DML** | Data Manipulation Language | `INSERT`, `UPDATE`, `DELETE` |
| **DQL** | Data Query Language | `SELECT` |
| **DCL** | Data Control Language | `GRANT`, `REVOKE` |
| **TCL** | Transaction Control Language | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |

---

## 3. Database Management

```sql
CREATE DATABASE college;
SHOW DATABASES;   -- MySQL
USE college;      -- MySQL
DROP DATABASE college;
```

> ⚠️ `DROP DATABASE` permanently removes the database and its contents. Use it carefully.

---

## 4. Table Creation and DDL

```sql
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks DECIMAL(5,2)
);

SHOW TABLES;             -- MySQL
DESCRIBE Students;       -- MySQL

ALTER TABLE Students ADD email VARCHAR(100);
ALTER TABLE Students MODIFY age SMALLINT; -- MySQL
ALTER TABLE Students RENAME COLUMN name TO student_name;
ALTER TABLE Students DROP COLUMN email;
RENAME TABLE Students TO Student_Details; -- MySQL
TRUNCATE TABLE Students;
DROP TABLE Students;
```

> `TRUNCATE` removes all rows but keeps the table structure. `DROP` removes the table itself.

---

## 5. Insert Data

```sql
-- Single row
INSERT INTO Students (student_id, name, age, city, marks)
VALUES (1, 'Rahul', 21, 'Indore', 85);

-- Multiple rows
INSERT INTO Students (student_id, name, age, city, marks)
VALUES
(2, 'Priya', 22, 'Bhopal', 90),
(3, 'Amit', 20, 'Surat', 75),
(4, 'Neha', 21, 'Ahmedabad', 95);

-- Partial columns
INSERT INTO Students (student_id, name)
VALUES (5, 'Riya');
```

> Columns omitted from an `INSERT` must allow `NULL` or have a default value.

---

## 6. Retrieve Data (DQL)

```sql
SELECT * FROM Students;
SELECT name, age FROM Students;
SELECT DISTINCT city FROM Students;
SELECT * FROM Students WHERE marks > 80;
SELECT * FROM Students WHERE age > 20 AND marks > 80;
SELECT * FROM Students WHERE city = 'Indore' OR city = 'Surat';
SELECT * FROM Students WHERE NOT city = 'Indore';
SELECT * FROM Students ORDER BY marks ASC;
SELECT * FROM Students ORDER BY marks DESC;
SELECT * FROM Students LIMIT 3;
SELECT * FROM Students LIMIT 3 OFFSET 2;
```

> `LIMIT` and `OFFSET` syntax is supported by MySQL and PostgreSQL; other systems may use different pagination syntax.

---

## 7. SQL Operators and Pattern Matching

```sql
-- Comparison: =, !=, <>, >, <, >=, <=
SELECT * FROM Students WHERE marks BETWEEN 70 AND 90;
SELECT * FROM Students WHERE city IN ('Indore', 'Surat');
SELECT * FROM Students WHERE city NOT IN ('Indore', 'Surat');
SELECT * FROM Students WHERE name LIKE 'A%';   -- starts with A
SELECT * FROM Students WHERE name LIKE '%a';   -- ends with a
SELECT * FROM Students WHERE name LIKE '%i%';  -- contains i
SELECT * FROM Students WHERE name LIKE '_a%';  -- second character a
SELECT * FROM Students WHERE city IS NULL;
SELECT * FROM Students WHERE city IS NOT NULL;
```

**`LIKE` wildcards:**

| Wildcard | Meaning |
|----------|---------|
| `%` | Matches zero or more characters |
| `_` | Matches exactly one character |

---

## 8. Update and Delete

```sql
UPDATE Students
SET marks = 95
WHERE student_id = 1;

UPDATE Students
SET city = 'Mumbai', marks = 88
WHERE student_id = 2;

DELETE FROM Students
WHERE student_id = 5;

-- Deletes every row:
DELETE FROM Students;
```

> ⚠️ Always check the `WHERE` condition before `UPDATE` or `DELETE`. Without `WHERE`, every row may be affected.

---

## 9. Aggregate Functions

```sql
SELECT COUNT(*) FROM Students;
SELECT SUM(marks) FROM Students;
SELECT AVG(marks) FROM Students;
SELECT MAX(marks) FROM Students;
SELECT MIN(marks) FROM Students;
SELECT ROUND(AVG(marks), 2) FROM Students;
```

> `COUNT`, `SUM`, `AVG`, `MAX` and `MIN` summarize values across rows.

---

## 10. GROUP BY and HAVING

```sql
SELECT city, COUNT(*) AS total_students
FROM Students
GROUP BY city;

SELECT city, SUM(marks) AS total_marks
FROM Students
GROUP BY city;

SELECT city, COUNT(*) AS total_students
FROM Students
GROUP BY city
HAVING COUNT(*) > 1;
```

> `WHERE` filters individual rows **before** grouping. `HAVING` filters **groups**, often using aggregate expressions.

---

## 11. Constraints

```sql
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 0,
    dept_id INT,
    CHECK (salary >= 0),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
```

| Constraint | Purpose |
|------------|---------|
| `PRIMARY KEY` | Uniquely identifies rows |
| `FOREIGN KEY` | Enforces a relationship between tables |
| `UNIQUE` | Prevents duplicate values |
| `NOT NULL` | Disallows `NULL` |
| `DEFAULT` | Supplies a value when none is given |
| `CHECK` | Validates a condition |

> `NULL` handling for `UNIQUE` constraints can vary by database.

---

## 12. SQL JOINS

Assume `Employees(emp_id, emp_name, dept_id)` and `Departments(dept_id, dept_name)` are related by `dept_id`.

```sql
-- INNER JOIN: matching rows only
SELECT e.emp_name, d.dept_name
FROM Employees e
INNER JOIN Departments d ON e.dept_id = d.dept_id;

-- LEFT JOIN: all left rows plus matching right rows
SELECT e.emp_name, d.dept_name
FROM Employees e
LEFT JOIN Departments d ON e.dept_id = d.dept_id;

-- RIGHT JOIN: all right rows plus matching left rows
SELECT e.emp_name, d.dept_name
FROM Employees e
RIGHT JOIN Departments d ON e.dept_id = d.dept_id;

-- FULL OUTER JOIN: all rows from both sides
SELECT e.emp_name, d.dept_name
FROM Employees e
FULL OUTER JOIN Departments d ON e.dept_id = d.dept_id;

-- CROSS JOIN: Cartesian product
SELECT e.emp_name, d.dept_name
FROM Employees e CROSS JOIN Departments d;

-- SELF JOIN: a table joined to itself (requires manager_id)
SELECT e.emp_name AS Employee, m.emp_name AS Manager
FROM Employees e
LEFT JOIN Employees m ON e.manager_id = m.emp_id;
```

> MySQL does not directly support `FULL OUTER JOIN`. A common workaround combines `LEFT JOIN` and `RIGHT JOIN` with `UNION`.

---

## 13. Subqueries

```sql
-- Students scoring above the overall average
SELECT *
FROM Students
WHERE marks > (SELECT AVG(marks) FROM Students);

-- IN with a subquery
SELECT *
FROM Students
WHERE city IN (
    SELECT city FROM Students WHERE marks > 90
);

-- EXISTS: departments with at least one employee
SELECT *
FROM Departments d
WHERE EXISTS (
    SELECT 1 FROM Employees e WHERE e.dept_id = d.dept_id
);

-- NOT EXISTS: departments without employees
SELECT *
FROM Departments d
WHERE NOT EXISTS (
    SELECT 1 FROM Employees e WHERE e.dept_id = d.dept_id
);
```

---

## 14. String Functions

Common functions: `UPPER()`, `LOWER()`, `LENGTH()`, `CONCAT()`, `SUBSTRING()`, `TRIM()`, `REPLACE()`, `LEFT()`, `RIGHT()`.

```sql
SELECT UPPER(name) FROM Students;
SELECT LOWER(name) FROM Students;
SELECT CONCAT(name, ' - ', city) FROM Students;
SELECT LENGTH(name) FROM Students;
SELECT SUBSTRING(name, 1, 3) FROM Students;
SELECT TRIM(' SQL ');
```

---

## 15. Date and Time Functions (MySQL examples)

```sql
SELECT CURRENT_DATE();
SELECT CURRENT_TIME();
SELECT CURRENT_TIMESTAMP();
SELECT YEAR('2026-12-01');
SELECT MONTH('2026-12-01');
SELECT DAY('2026-12-01');
SELECT DATE_ADD('2026-12-01', INTERVAL 7 DAY);
SELECT DATE_SUB('2026-12-01', INTERVAL 7 DAY);
SELECT DATEDIFF('2026-12-31', '2026-12-01');
```

> Date function names and interval syntax vary across database products.

---

## 16. Conditional and NULL Functions

```sql
SELECT name, marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Good'
        WHEN marks >= 50 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance
FROM Students;

-- MySQL IF()
SELECT name, IF(marks >= 40, 'Pass', 'Fail') AS result
FROM Students;

SELECT name, COALESCE(city, 'Unknown') AS city
FROM Students;

SELECT NULLIF(10, 10);
```

---

## 17. Views

```sql
CREATE VIEW Top_Students AS
SELECT * FROM Students WHERE marks >= 85;

SELECT * FROM Top_Students;

CREATE OR REPLACE VIEW Top_Students AS
SELECT * FROM Students WHERE marks >= 90;

DROP VIEW Top_Students;
```

> A view is a named query that can be queried like a table. Support for `CREATE OR REPLACE VIEW` varies by DBMS.

---

## 18. Indexes

```sql
CREATE INDEX idx_student_name ON Students(name);
CREATE UNIQUE INDEX idx_student_email ON Students(email);

-- MySQL
DROP INDEX idx_student_name ON Students;

-- PostgreSQL
DROP INDEX idx_student_name;
```

> Indexes can speed up reads but use storage and may slow writes. Create indexes based on actual query patterns and execution plans.

---

## 19. Transactions (TCL)

```sql
START TRANSACTION;

UPDATE Students
SET marks = 100
WHERE student_id = 1;

SAVEPOINT before_second_update;

UPDATE Students
SET marks = 95
WHERE student_id = 2;

ROLLBACK TO SAVEPOINT before_second_update;
COMMIT;

-- To undo all uncommitted work instead:
-- ROLLBACK;
```

> `COMMIT` saves transaction changes. `ROLLBACK` undoes uncommitted changes. Transaction syntax and behavior depend on the DBMS and storage engine.

---

## 20. Permissions (DCL)

```sql
-- MySQL-style examples
GRANT SELECT, INSERT
ON college.*
TO 'student'@'localhost';

REVOKE INSERT
ON college.*
FROM 'student'@'localhost';
```

> User creation, privilege syntax and role management vary between database systems.

---

## 21. Advanced SQL

### 21.1 UNION and UNION ALL

```sql
SELECT city FROM Students
UNION
SELECT city FROM Employees;

SELECT city FROM Students
UNION ALL
SELECT city FROM Employees;
```

> `UNION` removes duplicate result rows; `UNION ALL` retains them. Each query must return the same number of compatible columns.

### 21.2 Common Table Expressions (CTEs)

```sql
WITH High_Scorers AS (
    SELECT * FROM Students WHERE marks > 80
)
SELECT * FROM High_Scorers;

WITH Student_Count AS (
    SELECT COUNT(*) AS total FROM Students
),
Average_Marks AS (
    SELECT AVG(marks) AS avg_marks FROM Students
)
SELECT * FROM Student_Count
CROSS JOIN Average_Marks;
```

### 21.3 Window Functions

```sql
SELECT name, marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS row_num,
    RANK() OVER (ORDER BY marks DESC) AS rank_num,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank_num
FROM Students;

SELECT name, city, marks,
    RANK() OVER (
        PARTITION BY city ORDER BY marks DESC
    ) AS city_rank
FROM Students;

SELECT name, marks,
    LAG(marks) OVER (ORDER BY student_id) AS previous_marks,
    LEAD(marks) OVER (ORDER BY student_id) AS next_marks
FROM Students;

SELECT name, marks,
    NTILE(4) OVER (ORDER BY marks DESC) AS performance_group
FROM Students;
```

| Function | Behavior |
|----------|----------|
| `ROW_NUMBER` | Assigns unique sequential numbers |
| `RANK` | Leaves gaps after ties |
| `DENSE_RANK` | Does not leave gaps |
| `PARTITION BY` | Restarts calculations within each group |

### 21.4 Stored Procedure (MySQL)

```sql
DELIMITER //

CREATE PROCEDURE GetStudents()
BEGIN
    SELECT * FROM Students;
END //

DELIMITER ;

CALL GetStudents();
```

### 21.5 Stored Function (MySQL)

```sql
DELIMITER //

CREATE FUNCTION CalculateBonus(marks INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF marks >= 90 THEN
        RETURN 'High';
    ELSE
        RETURN 'Normal';
    END IF;
END //

DELIMITER ;

SELECT name, CalculateBonus(marks) FROM Students;
```

### 21.6 Triggers (MySQL)

```sql
CREATE TABLE Student_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    action_name VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER after_student_insert
AFTER INSERT ON Students
FOR EACH ROW
BEGIN
    INSERT INTO Student_Log (student_id, action_name)
    VALUES (NEW.student_id, 'INSERT');
END //

DELIMITER ;
```

> A trigger runs automatically when its configured event occurs. Trigger syntax differs by DBMS.

### 21.7 EXPLAIN

```sql
EXPLAIN
SELECT *
FROM Students
WHERE city = 'Indore';
```

> `EXPLAIN` shows the database's query execution plan. Use it to investigate scans, indexes, joins and estimated work.

---

## 22. Logical Query Processing Order

A simplified logical order:

1. `FROM` / `JOIN` and `ON`
2. `WHERE`
3. `GROUP BY`
4. `HAVING`
5. `SELECT`
6. `DISTINCT`
7. `ORDER BY`
8. `LIMIT` / `OFFSET`

> Exact internal execution may be optimized by the database.

```sql
SELECT city, AVG(marks) AS average_marks
FROM Students
WHERE age >= 20
GROUP BY city
HAVING AVG(marks) > 70
ORDER BY average_marks DESC
LIMIT 5;
```

---

## 23. Important Differences

### DELETE vs TRUNCATE vs DROP

| Command | Behavior |
|---------|----------|
| `DELETE` | Removes rows; supports `WHERE` |
| `TRUNCATE` | Removes all rows; retains the table structure |
| `DROP` | Removes the table and its structure |

> Transaction and identity-reset behavior varies by DBMS.

### PRIMARY KEY vs UNIQUE

A table has **one** `PRIMARY KEY` constraint (which may contain multiple columns). `UNIQUE` constraints prevent duplicate key values; `NULL` behavior varies by DBMS.

### WHERE vs HAVING

`WHERE` filters rows **before** grouping. `HAVING` filters groups **after** `GROUP BY`.

### UNION vs UNION ALL

`UNION` removes duplicate result rows. `UNION ALL` retains duplicates and is often less expensive.

---

## 24. Interview and Practical Queries

```sql
-- 1. All students
SELECT * FROM Students;

-- 2. Marks greater than 80
SELECT * FROM Students WHERE marks > 80;

-- 3. Highest marks
SELECT MAX(marks) FROM Students;

-- 4. Second-highest distinct marks
SELECT MAX(marks)
FROM Students
WHERE marks < (SELECT MAX(marks) FROM Students);

-- 5. Student count by city
SELECT city, COUNT(*) FROM Students GROUP BY city;

-- 6. Names starting with A
SELECT * FROM Students WHERE name LIKE 'A%';

-- 7. Above-average students
SELECT * FROM Students
WHERE marks > (SELECT AVG(marks) FROM Students);

-- 8. Cities appearing more than once
SELECT city, COUNT(*) AS total
FROM Students
GROUP BY city
HAVING COUNT(*) > 1;

-- 9. Top three students
SELECT * FROM Students ORDER BY marks DESC LIMIT 3;

-- 10. Third-highest distinct marks
SELECT DISTINCT marks
FROM Students
ORDER BY marks DESC
LIMIT 1 OFFSET 2;

-- 11. Marks between 70 and 90
SELECT * FROM Students WHERE marks BETWEEN 70 AND 90;

-- 12. Average marks by city
SELECT city, AVG(marks) FROM Students GROUP BY city;

-- 13. Duplicate marks
SELECT marks, COUNT(*) AS total
FROM Students
GROUP BY marks
HAVING COUNT(*) > 1;

-- 14. Highest scorer(s) in each city
SELECT *
FROM (
    SELECT *,
        RANK() OVER (PARTITION BY city ORDER BY marks DESC) AS rnk
    FROM Students
) ranked
WHERE rnk = 1;

-- 15. Students with no city
SELECT * FROM Students WHERE city IS NULL;
```

---

## 25. SQL Best Practices

- Use meaningful table and column names.
- Define primary keys and appropriate foreign keys.
- Select only the columns you need instead of using `SELECT *` in production.
- Check `WHERE` conditions carefully before `UPDATE` and `DELETE`.
- Use parameterized queries to prevent SQL injection.
- Index columns based on query patterns, not by default.
- Use transactions for operations that must succeed or fail together.
- Avoid unnecessary duplication and design relationships carefully.
- Back up important databases and test restore procedures.
- Use `EXPLAIN` to understand and improve query performance.

---

## 26. Learning Roadmap

| Level | Topics |
|-------|--------|
| **Beginner** | Database concepts, tables, `CREATE`, `INSERT`, `SELECT` |
| **Basic** | `WHERE`, `ORDER BY`, `DISTINCT`, `LIMIT`, comparison and logical operators |
| **Intermediate** | `UPDATE`, `DELETE`, aggregate functions, `GROUP BY`, `HAVING` |
| **Intermediate+** | Constraints, joins, subqueries, views and indexes |
| **Advanced** | Transactions, CTEs, window functions and query plans |
| **Expert** | Procedures, functions, triggers, database design and optimization |

---

## 27. Student Practice Tasks

1. Create a database named `CollegeDB` and a `Students` table.
2. Insert at least 10 student records.
3. Display all student records.
4. Display only name and marks.
5. Find students with marks greater than 75.
6. Find students from Indore.
7. Sort students by marks in descending order.
8. Find maximum, minimum and average marks.
9. Count the total number of students.
10. Count students in each city.
11. Display cities having more than two students.
12. Update one student's marks.
13. Delete a particular student.
14. Add an `email` column.
15. Find the second-highest distinct marks.
16. Create a view of students scoring above 80.
17. Create an index on the `name` column.
18. Rank students using `DENSE_RANK()`.

---

## 28. Learning Resources

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)
- [SQL Practice](https://www.sql-practice.com/)
- [HackerRank SQL](https://www.hackerrank.com/domains/sql)
- [LeetCode Database](https://leetcode.com/problemset/database/)

---

<p align="center"><i>SQL Command Sheet | Beginner to Advanced</i></p>