# Database Management System (SQL) Exercise Solutions

This file arranges the answers in sequence from **Q1 to Q28** in a clean notes format.

---

## Q1. How to create normal tables and complex tables in SQL? Explain.

A **table** is a database object that stores data in rows and columns.

### (a) Creating a Normal Table

A normal table contains basic columns without relationships.

**Syntax**

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    ...
);
```

**Example**

```sql
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
```

### (b) Creating a Complex Table

A complex table contains constraints like:

- Primary Key
- Foreign Key
- NOT NULL
- UNIQUE
- CHECK
- DEFAULT

**Example**

```sql
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);
```

Normal tables store simple data, while complex tables enforce data integrity using keys and constraints.

---

## Q2. What is the relationship between SQL and Relational Algebra?

Relational Algebra is a **procedural query language**, while SQL is a **declarative query language**.

### Relationship

- Relational Algebra forms the theoretical foundation of SQL.
- SQL implements most relational algebra operations.
- Users write SQL queries instead of relational algebra expressions.
- The DBMS internally converts SQL into relational algebra-like operations.

### Relational Algebra Operations in SQL

| Relational Algebra | SQL Equivalent |
| --- | --- |
| Selection (σ) | WHERE |
| Projection (π) | SELECT |
| Union (∪) | UNION |
| Difference (-) | EXCEPT / MINUS |
| Cartesian Product (×) | CROSS JOIN |
| Join (⨝) | JOIN |

**Example**

Relational Algebra:

```sql
σ(age > 20)(Student)
```

SQL:

```sql
SELECT *
FROM Student
WHERE age > 20;
```

SQL is based on relational algebra but is easier and more practical for database users.

---

## Q3. What are the parts of SQL language?

SQL is divided into five parts.

### 1. DDL (Data Definition Language)

Used to define database objects.

Commands:

- CREATE
- ALTER
- DROP
- TRUNCATE
- RENAME

**Example**

```sql
CREATE TABLE Student (
    id INT,
    name VARCHAR(50)
);
```

### 2. DML (Data Manipulation Language)

Used to manipulate records.

Commands:

- INSERT
- UPDATE
- DELETE

**Example**

```sql
INSERT INTO Student
VALUES (1, 'Suman');
```

### 3. DQL (Data Query Language)

Used to retrieve data.

```sql
SELECT * FROM Student;
```

### 4. DCL (Data Control Language)

Used to control permissions.

Commands:

- GRANT
- REVOKE

**Example**

```sql
GRANT SELECT
ON Student
TO user1;
```

### 5. TCL (Transaction Control Language)

Used to manage transactions.

Commands:

- COMMIT
- ROLLBACK
- SAVEPOINT

**Example**

```sql
COMMIT;
```

---

## Q4. Write the differences between DDL and DML.

| DDL | DML |
| --- | --- |
| Defines database structure | Manages data |
| Works on tables and databases | Works on records |
| Auto-commits changes | Can be rolled back before commit |
| Changes schema | Changes data |
| CREATE, ALTER, DROP | INSERT, UPDATE, DELETE |

**Example**

DDL:

```sql
CREATE TABLE Student (
    id INT
);
```

DML:

```sql
INSERT INTO Student
VALUES (1);
```

---

## Q5. Explain different types of constraints. How does SQL implement integrity constraints?

Constraints enforce rules on data to maintain accuracy and consistency.

### Types of Constraints

#### 1. PRIMARY KEY

Uniquely identifies each record.

```sql
student_id INT PRIMARY KEY
```

#### 2. FOREIGN KEY

Maintains relationships between tables.

```sql
FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
```

#### 3. NOT NULL

Prevents NULL values.

```sql
name VARCHAR(50) NOT NULL
```

#### 4. UNIQUE

Prevents duplicate values.

```sql
email VARCHAR(100) UNIQUE
```

#### 5. CHECK

Checks specified conditions.

```sql
CHECK (age >= 18)
```

#### 6. DEFAULT

Assigns a default value.

```sql
city VARCHAR(30) DEFAULT 'Kathmandu'
```

### Integrity Constraints

SQL maintains three main integrity constraints:

- Entity Integrity (Primary Key)
- Referential Integrity (Foreign Key)
- Domain Integrity (CHECK, NOT NULL, DEFAULT)

---

## Q6. Explain INSERT, DELETE and UPDATE operations in relational databases.

### INSERT

Adds new records.

```sql
INSERT INTO table_name(column1, column2)
VALUES (value1, value2);
```

**Example**

```sql
INSERT INTO Student(name, age)
VALUES ('Suman', 20);
```

### UPDATE

Modifies existing records.

```sql
UPDATE table_name
SET column = value
WHERE condition;
```

**Example**

```sql
UPDATE Student
SET age = 21
WHERE name = 'Suman';
```

### DELETE

Removes records.

```sql
DELETE FROM table_name
WHERE condition;
```

**Example**

```sql
DELETE FROM Student
WHERE student_id = 1;
```

---

## Q7. Discuss DROP clause with suitable example.

The **DROP** statement permanently removes a database object such as a table, database, view, or index.

**Syntax**

```sql
DROP TABLE table_name;
```

**Example**

```sql
DROP TABLE Student;
```

```sql
DROP DATABASE School;
```

It deletes the object permanently and removes both structure and data.

---

## Q8. Write the syntax of ALTER statement to add a new attribute in a relation.

The **ALTER TABLE** statement modifies the structure of an existing table.

**Syntax**

```sql
ALTER TABLE table_name
ADD column_name datatype;
```

**Example**

```sql
ALTER TABLE Student
ADD phone VARCHAR(15);
```

This adds a new column named `phone` to the `Student` table.

---

## Q9. Explain the ways to insert records into a table with example.

### (1) Insert One Record

```sql
INSERT INTO Student(name, age)
VALUES ('Suman', 20);
```

### (2) Insert Multiple Records

```sql
INSERT INTO Student(name, age)
VALUES
('Ram', 21),
('Hari', 22),
('Sita', 19);
```

### (3) Insert Data from Another Table

```sql
INSERT INTO NewStudent(name, age)
SELECT name, age
FROM Student;
```

---

## Q10. What is the importance of UPDATE statement? Write syntax of UPDATE statement and an example.

The **UPDATE** statement is used to modify existing records in a table without deleting them.

### Importance

- Corrects wrong data.
- Updates old information.
- Maintains accurate records.
- Saves time by modifying only required rows.

### Syntax

```sql
UPDATE table_name
SET column1 = value1,
    column2 = value2
WHERE condition;
```

### Example

```sql
UPDATE Student
SET city = 'Kathmandu',
    age = 22
WHERE student_id = 1;
```

If the `WHERE` clause is omitted, every row in the table will be updated.

---

## Q11. Write the differences and similarities between DELETE statement and TRUNCATE statement.

Both **DELETE** and **TRUNCATE** are used to remove data from a table, but they work differently.

### Differences

| DELETE | TRUNCATE |
| --- | --- |
| Removes selected rows or all rows | Removes all rows from a table |
| Uses `WHERE` clause | Does not support `WHERE` clause |
| DML (Data Manipulation Language) | DDL (Data Definition Language) |
| Can be rolled back before `COMMIT` | Usually cannot be rolled back after execution, depending on DBMS |
| Slower because rows are deleted one by one | Faster because the entire table data is removed at once |
| Table structure remains | Table structure remains |
| Auto-increment value is usually not reset | Auto-increment value is reset in MySQL |

### Syntax of DELETE

```sql
DELETE FROM Student
WHERE student_id = 5;
```

### Syntax of TRUNCATE

```sql
TRUNCATE TABLE Student;
```

### Similarities

- Both remove data from a table.
- Both keep the table structure intact.
- Both free storage space occupied by deleted records.
- Both require appropriate user privileges.

---

## Q12. Describe the different clauses in the syntax of an SQL query and show what type of constructs can be specified in each clause.

The basic SQL query syntax is:

```sql
SELECT column_list
FROM table_name
WHERE condition
GROUP BY column_name
HAVING condition
ORDER BY column_name ASC|DESC;
```

### 1. SELECT Clause

Used to specify the columns to retrieve.

**Example**

```sql
SELECT name, age
FROM Student;
```

### 2. FROM Clause

Specifies the table(s) from which data is retrieved.

**Example**

```sql
SELECT *
FROM Student;
```

### 3. WHERE Clause

Filters rows based on a condition.

**Example**

```sql
SELECT *
FROM Student
WHERE age > 20;
```

### 4. GROUP BY Clause

Groups rows with the same values.

**Example**

```sql
SELECT department, COUNT(*)
FROM Employee
GROUP BY department;
```

### 5. HAVING Clause

Filters groups created by `GROUP BY`.

**Example**

```sql
SELECT department, AVG(salary)
FROM Employee
GROUP BY department
HAVING AVG(salary) > 50000;
```

### 6. ORDER BY Clause

Sorts the result in ascending or descending order.

**Example**

```sql
SELECT *
FROM Student
ORDER BY age DESC;
```

### Summary

| Clause | Purpose |
| --- | --- |
| SELECT | Select columns |
| FROM | Specify table |
| WHERE | Filter rows |
| GROUP BY | Group records |
| HAVING | Filter groups |
| ORDER BY | Sort results |

---

## Q13. What is the main difference between WHERE and HAVING clause?

Both `WHERE` and `HAVING` filter data, but they are used at different stages of query execution.

### Differences

| WHERE | HAVING |
| --- | --- |
| Filters individual rows | Filters groups of rows |
| Used before `GROUP BY` | Used after `GROUP BY` |
| Cannot use aggregate functions directly | Can use aggregate functions |
| Works on rows | Works on grouped data |

### Example using WHERE

```sql
SELECT *
FROM Employee
WHERE salary > 50000;
```

### Example using HAVING

```sql
SELECT department, AVG(salary)
FROM Employee
GROUP BY department
HAVING AVG(salary) > 50000;
```

Use `WHERE` to filter records before grouping, and `HAVING` to filter after grouping using aggregate functions.

---

## Q14. What are different set operations provided by SQL?

Set operations combine the results of two or more `SELECT` queries.

### 1. UNION

Combines results and removes duplicate rows.

```sql
SELECT city FROM Student
UNION
SELECT city FROM Teacher;
```

### 2. UNION ALL

Combines results and keeps duplicate rows.

```sql
SELECT city FROM Student
UNION ALL
SELECT city FROM Teacher;
```

### 3. INTERSECT

Returns only the common rows from both queries.

```sql
SELECT city FROM Student
INTERSECT
SELECT city FROM Teacher;
```

> Note: `INTERSECT` is not supported in MySQL but is available in databases like PostgreSQL and SQL Server.

### 4. EXCEPT (or MINUS in Oracle)

Returns rows from the first query that are not present in the second query.

```sql
SELECT city FROM Student
EXCEPT
SELECT city FROM Teacher;
```

> Note: MySQL does not support `EXCEPT`; Oracle uses `MINUS`.

### Conditions for Set Operations

- Both queries must have the same number of columns.
- Corresponding columns must have compatible data types.
- The column order should match.

---

## Q15. Explain various types of JOIN with examples.

A **JOIN** combines data from two or more tables based on a related column.

Assume two tables:

### Student

| student_id | name | dept_id |
| --- | --- | --- |
| 1 | Suman | 1 |
| 2 | Ram | 2 |
| 3 | Hari | 1 |

### Department

| dept_id | dept_name |
| --- | --- |
| 1 | CSIT |
| 2 | BCA |
| 3 | BIM |

### 1. INNER JOIN

Returns only matching records from both tables.

```sql
SELECT s.name, d.dept_name
FROM Student s
INNER JOIN Department d
ON s.dept_id = d.dept_id;
```

### 2. LEFT JOIN

Returns all records from the left table and matching records from the right table.

```sql
SELECT s.name, d.dept_name
FROM Student s
LEFT JOIN Department d
ON s.dept_id = d.dept_id;
```

### 3. RIGHT JOIN

Returns all records from the right table and matching records from the left table.

```sql
SELECT s.name, d.dept_name
FROM Student s
RIGHT JOIN Department d
ON s.dept_id = d.dept_id;
```

### 4. CROSS JOIN

Returns every possible combination of rows from both tables.

```sql
SELECT s.name, d.dept_name
FROM Student s
CROSS JOIN Department d;
```

### 5. SELF JOIN

A table is joined with itself.

```sql
SELECT A.name AS Employee,
       B.name AS Manager
FROM Employee A
JOIN Employee B
ON A.manager_id = B.employee_id;
```

### Summary of JOIN Types

| JOIN Type | Description |
| --- | --- |
| INNER JOIN | Returns only matching rows |
| LEFT JOIN | All rows from the left table + matching rows from the right |
| RIGHT JOIN | All rows from the right table + matching rows from the left |
| CROSS JOIN | Every possible combination of rows |
| SELF JOIN | Joins a table with itself |

---

## Q16. What are the wildcard operators in SQL?

Wildcard operators are special characters used with the `LIKE` operator to search for patterns in text values.

### Types of Wildcards

#### 1. `%` (Percent)

Represents zero, one, or more characters.

**Example:** Names starting with `S`

```sql
SELECT *
FROM Student
WHERE name LIKE 'S%';
```

**Example:** Names ending with `a`

```sql
SELECT *
FROM Student
WHERE name LIKE '%a';
```

**Example:** Names containing `it`

```sql
SELECT *
FROM Student
WHERE name LIKE '%it%';
```

#### 2. `_` (Underscore)

Represents exactly one character.

**Example:** Four-letter names

```sql
SELECT *
FROM Student
WHERE name LIKE '____';
```

**Example:** Names starting with `R` and having four letters

```sql
SELECT *
FROM Student
WHERE name LIKE 'R___';
```

---

## Q17. Define aggregate function. How do you count the number of unique entries in a column?

An **aggregate function** performs a calculation on multiple rows and returns a single value.

### Common Aggregate Functions

- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()

### Counting Unique Values

Use `COUNT(DISTINCT column_name)`.

```sql
SELECT COUNT(DISTINCT city)
FROM Student;
```

This returns the number of different cities in the `Student` table.

---

## Q18. What do you mean by subqueries? Write the advantages of subqueries.

A **subquery** is a query written inside another SQL query. It is also called a nested query or inner query.

The inner query executes first, and its result is used by the outer query.

### Syntax

```sql
SELECT column_name
FROM table_name
WHERE column_name OPERATOR (
    SELECT column_name
    FROM table_name
);
```

### Example

Find employees earning more than the average salary.

```sql
SELECT emp_name
FROM Employee
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
);
```

### Advantages of Subqueries

- Simplifies complex SQL queries.
- Eliminates the need for temporary tables.
- Makes queries easier to understand.
- Can be used with SELECT, INSERT, UPDATE, and DELETE.
- Helps compare values with aggregate functions.
- Improves readability for nested conditions.

---

## Q19. Explain the role of views in SQL and how they are defined. Explain how views are typically implemented.

A **View** is a virtual table created from one or more existing tables.

A view stores the SQL query, not the actual data.

### Advantages of Views

- Hides sensitive data.
- Simplifies complex queries.
- Improves security.
- Presents customized data.
- Reuses frequently used queries.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name
WHERE condition;
```

### Example

```sql
CREATE VIEW CSIT_Students AS
SELECT student_id, name
FROM Student
WHERE course = 'BSc CSIT';
```

### Using the View

```sql
SELECT *
FROM CSIT_Students;
```

### Deleting a View

```sql
DROP VIEW CSIT_Students;
```

### How Views are Implemented

#### 1. Virtual View

- Stores only the SQL query.
- Data is fetched from the base table whenever the view is accessed.
- Uses less storage.

#### 2. Materialized View

- Stores the actual query result.
- Provides faster access.
- Requires periodic updates.
- Not directly supported in MySQL.

---

## Q20. Explain the problems that may arise when one attempts to update a view.

Updating a view is not always possible. Some views are read-only.

### Problems While Updating a View

1. View created using JOIN.
2. Aggregate functions such as COUNT(), SUM(), AVG(), MAX(), or MIN().
3. GROUP BY clause.
4. DISTINCT keyword.
5. Computed columns.
6. Missing primary key.

### Example of an Updatable View

```sql
CREATE VIEW StudentView AS
SELECT student_id, name, city
FROM Student;
```

```sql
UPDATE StudentView
SET city = 'Kathmandu'
WHERE student_id = 1;
```

### Example of a Non-Updatable View

```sql
CREATE VIEW DeptSalary AS
SELECT department, AVG(salary)
FROM Employee
GROUP BY department;
```

```sql
UPDATE DeptSalary
SET department = 'IT'
WHERE department = 'HR';
```

This fails because the view uses an aggregate function and GROUP BY.

---

## Q21. Create the following tables by specifying the Primary Key, NOT NULL, and Foreign Key constraints.

Tables:

- Department(dept_no, d_name, city)
- Employee(emp_id, e_name, salary)
- Works(dept_no, emp_id)

### Create Department

```sql
CREATE TABLE Department (
    dept_no INT PRIMARY KEY,
    d_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL
);
```

### Create Employee

```sql
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    e_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);
```

### Create Works

```sql
CREATE TABLE Works (
    dept_no INT NOT NULL,
    emp_id INT NOT NULL,
    PRIMARY KEY (dept_no, emp_id),
    FOREIGN KEY (dept_no) REFERENCES Department(dept_no),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);
```

Primary Key uniquely identifies each row, NOT NULL prevents empty values, and Foreign Key maintains referential integrity.

---

## Q22. Consider the following schema:

```sql
Suppliers(sid, sname, address)
Parts(pid, pname, color)
Catalog(sid, pid, cost)
```

### (a) Find the names of parts for which there is some supplier.

```sql
SELECT DISTINCT p.pname
FROM Parts p
JOIN Catalog c ON p.pid = c.pid;
```

### (b) Find the names of suppliers who supply every part.

```sql
SELECT s.sname
FROM Suppliers s
JOIN Catalog c ON s.sid = c.sid
GROUP BY s.sid, s.sname
HAVING COUNT(DISTINCT c.pid) = (
    SELECT COUNT(*)
    FROM Parts
);
```

### (c) Find the names of suppliers who supply every red part.

```sql
SELECT s.sname
FROM Suppliers s
JOIN Catalog c ON s.sid = c.sid
JOIN Parts p ON c.pid = p.pid
WHERE p.color = 'Red'
GROUP BY s.sid, s.sname
HAVING COUNT(DISTINCT p.pid) = (
    SELECT COUNT(*)
    FROM Parts
    WHERE color = 'Red'
);
```

### (d) Find the names of parts supplied by Acme Widget Suppliers and by no one else.

```sql
SELECT p.pname
FROM Parts p
JOIN Catalog c ON p.pid = c.pid
JOIN Suppliers s ON c.sid = s.sid
WHERE s.sname = 'Acme Widget Suppliers'
AND p.pid NOT IN (
    SELECT pid
    FROM Catalog
    WHERE sid <> (
        SELECT sid
        FROM Suppliers
        WHERE sname = 'Acme Widget Suppliers'
    )
);
```

### (e) Find the sids of suppliers who charge more for some part than the average cost of that part.

```sql
SELECT DISTINCT c.sid
FROM Catalog c
WHERE c.cost > (
    SELECT AVG(cost)
    FROM Catalog
    WHERE pid = c.pid
);
```

### (f) Find the sids of suppliers who supply only red parts.

```sql
SELECT DISTINCT s.sid
FROM Suppliers s
JOIN Catalog c ON s.sid = c.sid
JOIN Parts p ON c.pid = p.pid
GROUP BY s.sid
HAVING COUNT(*) = SUM(CASE WHEN p.color = 'Red' THEN 1 ELSE 0 END);
```

### (g) Find the sids of suppliers who supply a red part and a green part.

```sql
SELECT s.sid
FROM Suppliers s
JOIN Catalog c ON s.sid = c.sid
JOIN Parts p ON c.pid = p.pid
GROUP BY s.sid
HAVING SUM(CASE WHEN p.color = 'Red' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN p.color = 'Green' THEN 1 ELSE 0 END) > 0;
```

### (h) Find the sids of suppliers who supply a red part or a green part.

```sql
SELECT DISTINCT s.sid
FROM Suppliers s
JOIN Catalog c ON s.sid = c.sid
JOIN Parts p ON c.pid = p.pid
WHERE p.color IN ('Red', 'Green');
```

---

## Q23. Consider the following relational schema

```sql
Student(name, roll_number, address, mail)
Admission(roll_number, course, semester)
Faculty(course, faculty, semester)
Offering(branch, course)
```

### (a) Name of students admitted in a particular course in a given semester.

```sql
SELECT s.name
FROM Student s
JOIN Admission a ON s.roll_number = a.roll_number
WHERE a.course = 'BSc CSIT'
AND a.semester = 1;
```

### (b) Students who have taken all courses offered by the faculty 'Amrit'.

```sql
SELECT s.name
FROM Student s
JOIN Admission a ON s.roll_number = a.roll_number
WHERE a.course IN (
    SELECT course
    FROM Faculty
    WHERE faculty = 'Amrit'
)
GROUP BY s.roll_number, s.name
HAVING COUNT(DISTINCT a.course) = (
    SELECT COUNT(*)
    FROM Faculty
    WHERE faculty = 'Amrit'
);
```

### (c) All the courses taken by student 'Aarav'.

```sql
SELECT course
FROM Admission
WHERE roll_number = (
    SELECT roll_number
    FROM Student
    WHERE name = 'Aarav'
);
```

### (d) Name all the faculty who had taught student 'Aarav'.

```sql
SELECT DISTINCT faculty
FROM Faculty
WHERE course IN (
    SELECT course
    FROM Admission
    WHERE roll_number = (
        SELECT roll_number
        FROM Student
        WHERE name = 'Aarav'
    )
);
```

### (e) Find the names of all students who are studying the same courses.

```sql
SELECT DISTINCT s1.name, s2.name
FROM Student s1
JOIN Admission a1 ON s1.roll_number = a1.roll_number
JOIN Admission a2 ON a1.course = a2.course
AND a1.roll_number <> a2.roll_number
JOIN Student s2 ON a2.roll_number = s2.roll_number;
```

---

## Q24. Consider the relational database

```sql
Employee(emp_name, street, city)
Works(emp_name, comp_name, salary)
Manager(emp_name, manager_name)
```

### (a) Modify the database so that 'Ajay' now lives in Kathmandu.

```sql
UPDATE Employee
SET city = 'Kathmandu'
WHERE emp_name = 'Ajay';
```

### (b) Give all employees of 'KEC Publications' a 10% raise in salary.

```sql
UPDATE Works
SET salary = salary * 1.10
WHERE comp_name = 'KEC Publications';
```

### (c) Give all managers of 'KEC Publications' a 15% raise in salary.

```sql
UPDATE Works
SET salary = salary * 1.15
WHERE emp_name IN (
    SELECT manager_name
    FROM Manager
)
AND comp_name = 'KEC Publications';
```

---

## Q25. Assume the database about Company.

### Schema

```sql
Employee(ss#, name)
Company(cname, address)
Works(ss#, cname)
Supervises(supervisor_ss#, employee_ss#)
```

### (a) Find the names of all the supervisors that work in companies whose address is 'Kathmandu'.

```sql
SELECT DISTINCT e.name
FROM Employee e
JOIN Supervises s ON e.ss# = s.supervisor_ss#
JOIN Works w ON e.ss# = w.ss#
JOIN Company c ON w.cname = c.cname
WHERE c.address = 'Kathmandu';
```

### (b) Find the names of all the companies who have more than 4 supervisors.

```sql
SELECT c.cname
FROM Company c
JOIN Works w ON c.cname = w.cname
JOIN Supervises s ON w.ss# = s.supervisor_ss#
GROUP BY c.cname
HAVING COUNT(DISTINCT s.supervisor_ss#) > 4;
```

### (c) Find the name of the supervisors who has the largest number of employees.

```sql
SELECT e.name
FROM Employee e
JOIN Supervises s ON e.ss# = s.supervisor_ss#
GROUP BY e.ss#, e.name
ORDER BY COUNT(s.employee_ss#) DESC
LIMIT 1;
```

---

## Q26. Assume the database about Company.

### Schema

```sql
Employee(ss#, name)
Company(cname, address)
Works(ss#, cname)
Supervises(supervisor_ss#, employee_ss#)
```

### (a) Find the names of all the supervisors that work in companies whose address equals 'Biratnagar'.

```sql
SELECT DISTINCT e.name
FROM Employee e
JOIN Supervises s ON e.ss# = s.supervisor_ss#
JOIN Works w ON e.ss# = w.ss#
JOIN Company c ON w.cname = c.cname
WHERE c.address = 'Biratnagar';
```

### (b) Find the names of all the companies who have more than 10 employees.

```sql
SELECT cname
FROM Works
GROUP BY cname
HAVING COUNT(ss#) > 10;
```

### (c) Find the name of the supervisors who has the minimum number of employees.

```sql
SELECT e.name
FROM Employee e
JOIN Supervises s ON e.ss# = s.supervisor_ss#
GROUP BY e.ss#, e.name
ORDER BY COUNT(s.employee_ss#) ASC
LIMIT 1;
```

---

## Q27. Assume the database about Company.

### Schema

```sql
Supplier(supplier_id, supplier_name, city)
Supplies(supplier_id, part_id, quantity)
Parts(part_id, part_name, color, weight)
```

### (a) Find the name of all suppliers located in city 'Kathmandu'.

```sql
SELECT supplier_name
FROM Supplier
WHERE city = 'Kathmandu';
```

### (b) Find the names of all parts supplied to 'ABC Company'.

```sql
SELECT DISTINCT p.part_name
FROM Parts p
JOIN Supplies s ON p.part_id = s.part_id
JOIN Supplier sp ON s.supplier_id = sp.supplier_id
WHERE sp.supplier_name = 'ABC Company';
```

### (c) Find the names of all parts supplied in quantity greater than 300.

```sql
SELECT DISTINCT p.part_name
FROM Parts p
JOIN Supplies s ON p.part_id = s.part_id
WHERE s.quantity > 300;
```

### (d) Find the number of parts supplied by 'ABC Company'.

```sql
SELECT COUNT(DISTINCT s.part_id) AS Total_Parts
FROM Supplies s
JOIN Supplier sp ON s.supplier_id = sp.supplier_id
WHERE sp.supplier_name = 'ABC Company';
```

### (e) Find the names of all suppliers who supply more than 30 different parts.

```sql
SELECT sp.supplier_name
FROM Supplier sp
JOIN Supplies s ON sp.supplier_id = s.supplier_id
GROUP BY sp.supplier_id, sp.supplier_name
HAVING COUNT(DISTINCT s.part_id) > 30;
```

---

## Q28. Consider the relational database

```sql
Employee(
    eno,
    ename,
    deptno,
    basic_salary,
    job_status
)

Project(
    pno,
    pname,
    no_of_staff
)

Working_on(
    pno,
    eno,
    pjob
)

Offering(
    branch,
    course
)
```

### (a) Find the names of all employees who do not work in the department where 'Dev' is working.

```sql
SELECT ename
FROM Employee
WHERE deptno <> (
    SELECT deptno
    FROM Employee
    WHERE ename = 'Dev'
);
```

### (b) Compute total and average salary of professors, research fellows and office assistants.

```sql
SELECT
    job_status,
    SUM(basic_salary) AS Total_Salary,
    AVG(basic_salary) AS Average_Salary
FROM Employee
WHERE job_status IN ('Professor', 'Research Fellow', 'Office Assistant')
GROUP BY job_status;
```

### (c) Find the names of those employees of department number 3 and who get more salary than the highest paid employee of department number 5.

```sql
SELECT ename
FROM Employee
WHERE deptno = 3
AND basic_salary > (
    SELECT MAX(basic_salary)
    FROM Employee
    WHERE deptno = 5
);
```

### (d) Find the employee numbers of those employees who are not working in any project.

```sql
SELECT eno
FROM Employee
WHERE eno NOT IN (
    SELECT eno
    FROM Working_on
);
```