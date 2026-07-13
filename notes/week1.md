# MySQL Practice Questions - Week 1

## Part 1: Basic Questions

### Q1. What is MySQL?
MySQL is an open-source relational database management system used to store and manage data.

### Q2. What is a database?
A database is an organized collection of related data.

### Q3. What is a table?
A table is a structure inside a database that stores data in rows and columns.

### Q4. What is the difference between a database and a table?
A database stores multiple tables. A table stores records for one topic or entity.

### Q5. What is SQL?
SQL stands for Structured Query Language. It is used to communicate with databases.

### Q6. Write the command to display all databases.
```sql
SHOW DATABASES;
```

### Q7. Write the command to create a database named `college`.
```sql
CREATE DATABASE college;
```

### Q8. Write the command to select the `college` database.
```sql
USE college;
```

### Q9. Write the command to display all tables.
```sql
SHOW TABLES;
```

### Q10. Write the command to exit MySQL.
```sql
EXIT;
```

## Part 2: Database Practice

### Q11. Create a database named `library`.
```sql
CREATE DATABASE library;
```

### Q12. Delete the `library` database.
```sql
DROP DATABASE library;
```

### Q13. Show all databases.
```sql
SHOW DATABASES;
```

### Q14. Switch to the `school` database.
```sql
USE school;
```

### Q15. What happens if you try to use a database that doesn't exist?
MySQL returns an error saying the database does not exist.

## Part 3: Table Practice

### Q16. Create a table named `students` with the columns `id`, `name`, `age`, `email`.
```sql
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100)
);
```

### Q17. Display the structure of the `students` table.
```sql
DESCRIBE students;
```

### Q18. Show all tables in the current database.
```sql
SHOW TABLES;
```

### Q19. Delete the `students` table.
```sql
DROP TABLE students;
```

### Q20. What is the purpose of `AUTO_INCREMENT`?
It automatically increases the value of a numeric column for each new row.

## Part 4: Insert Data

### Q21. Insert one student.
```sql
INSERT INTO students (name, age, email)
VALUES ('Suman', 20, 'suman@example.com');
```

### Q22. Insert five students at once.
```sql
INSERT INTO students (name, age, email)
VALUES
('Suman', 20, 'suman@example.com'),
('Ram', 21, 'ram@example.com'),
('Hari', 18, 'hari@example.com'),
('Sita', 19, 'sita@example.com'),
('Gita', 22, 'gita@example.com');
```

### Q23. Insert a student with only `name` and `age`.
```sql
INSERT INTO students (name, age)
VALUES ('Mina', 19);
```

### Q24. What happens if a `NOT NULL` column is left empty?
MySQL gives an error because the column must contain a value.

### Q25. Insert your own information into the table.
```sql
INSERT INTO students (name, age, email)
VALUES ('Your Name', 20, 'yourname@example.com');
```

## Part 5: SELECT Queries

### Q26. Display all students.
```sql
SELECT * FROM students;
```

### Q27. Display only the names.
```sql
SELECT name FROM students;
```

### Q28. Display only the age and city.
```sql
SELECT age, city FROM students;
```

### Q29. Find students whose age is 20.
```sql
SELECT * FROM students
WHERE age = 20;
```

### Q30. Find students older than 20.
```sql
SELECT * FROM students
WHERE age > 20;
```

### Q31. Find students younger than 20.
```sql
SELECT * FROM students
WHERE age < 20;
```

### Q32. Find the student named "Ram".
```sql
SELECT * FROM students
WHERE name = 'Ram';
```

### Q33. Find students not from Kathmandu.
```sql
SELECT * FROM students
WHERE city <> 'Kathmandu';
```

### Q34. Display only the first three students.
```sql
SELECT * FROM students
LIMIT 3;
```

### Q35. Display all students sorted by age.
```sql
SELECT * FROM students
ORDER BY age;
```

## Part 6: UPDATE

### Q36. Update Ram's age to 25.
```sql
UPDATE students
SET age = 25
WHERE name = 'Ram';
```

### Q37. Change Sita's city to Lalitpur.
```sql
UPDATE students
SET city = 'Lalitpur'
WHERE name = 'Sita';
```

### Q38. Update your own email address.
```sql
UPDATE students
SET email = 'newemail@example.com'
WHERE name = 'Your Name';
```

### Q39. Increase everyone's age by 1.
```sql
UPDATE students
SET age = age + 1;
```

### Q40. What happens if `WHERE` is omitted in an `UPDATE` statement?
All rows are updated.

## Part 7: DELETE

### Q41. Delete the student named Hari.
```sql
DELETE FROM students
WHERE name = 'Hari';
```

### Q42. Delete the student with ID 4.
```sql
DELETE FROM students
WHERE id = 4;
```

### Q43. Delete all students.
```sql
DELETE FROM students;
```

### Q44. Delete the table.
```sql
DROP TABLE students;
```

### Q45. Delete the entire database.
```sql
DROP DATABASE school;
```

## Part 8: Real-Life Practice - Student Management System

### Create the database
```sql
CREATE DATABASE student_management;
USE student_management;
```

### Create the table
```sql
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT,
    address VARCHAR(150),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    course VARCHAR(100),
    semester INT
);
```

### Q46. Insert 10 students.
```sql
INSERT INTO students (name, gender, age, address, email, phone, course, semester)
VALUES
('Suman', 'Male', 20, 'Kathmandu', 'suman@example.com', '9800000001', 'BSc CSIT', 5),
('Ram', 'Male', 21, 'Pokhara', 'ram@example.com', '9800000002', 'BSc CSIT', 5),
('Hari', 'Male', 18, 'Biratnagar', 'hari@example.com', '9800000003', 'BCA', 1),
('Sita', 'Female', 19, 'Janakpur', 'sita@example.com', '9800000004', 'BSc CSIT', 2),
('Gita', 'Female', 22, 'Butwal', 'gita@example.com', '9800000005', 'BBA', 3),
('Mina', 'Female', 23, 'Kathmandu', 'mina@example.com', '9800000006', 'BSc CSIT', 6),
('Rajan', 'Male', 24, 'Lalitpur', 'rajan@example.com', '9800000007', 'BIM', 4),
('Nisha', 'Female', 20, 'Bhaktapur', 'nisha@example.com', '9800000008', 'BSc CSIT', 1),
('Arjun', 'Male', 22, 'Kathmandu', 'arjun@example.com', '9800000009', 'BCA', 7),
('Puja', 'Female', 21, 'Pokhara', 'puja@example.com', '9800000010', 'BSc CSIT', 5);
```

### Q47. Display all students.
```sql
SELECT * FROM students;
```

### Q48. Display students older than 20.
```sql
SELECT * FROM students
WHERE age > 20;
```

### Q49. Display students from Kathmandu.
```sql
SELECT * FROM students
WHERE address = 'Kathmandu';
```

### Q50. Update one student's phone number.
```sql
UPDATE students
SET phone = '9811111111'
WHERE name = 'Ram';
```

### Q51. Delete one student.
```sql
DELETE FROM students
WHERE name = 'Hari';
```

### Q52. Display only names and emails.
```sql
SELECT name, email FROM students;
```

### Q53. Display students whose course is BSc CSIT.
```sql
SELECT * FROM students
WHERE course = 'BSc CSIT';
```

### Q54. Display students in Semester 5.
```sql
SELECT * FROM students
WHERE semester = 5;
```

### Q55. Delete all Semester 1 students.
```sql
DELETE FROM students
WHERE semester = 1;
```

## Part 9: Challenge Questions

### Q56. Create a table without using `AUTO_INCREMENT`.
```sql
CREATE TABLE students_manual (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    email VARCHAR(100)
);
```

### Q57. Can two students have the same email? Why?
Usually no, because email should be unique for each student.

### Q58. What is the difference between `DELETE`, `DROP`, and `TRUNCATE`?
`DELETE` removes selected rows, `TRUNCATE` removes all rows from a table, and `DROP` removes the entire table or database structure.

### Q59. What is a Primary Key?
A Primary Key is a column that uniquely identifies each row in a table.

### Q60. Why should every table have a Primary Key?
It prevents duplicate rows and makes each record easy to identify.