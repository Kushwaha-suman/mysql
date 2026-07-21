# MySQL Practice Questions - Week 3

## Part 1: Primary Key

### Q1. What is a Primary Key?
A Primary Key is a column, or set of columns, that uniquely identifies each row in a table.

### Q2. Why can't a Primary Key contain duplicate values?
Because its purpose is to uniquely identify every record.

### Q3. Can a Primary Key contain NULL?
No. A Primary Key cannot contain NULL values.

### Q4. Create a table with a Primary Key.
```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    city VARCHAR(50)
);
```

### Q5. What happens if two rows have the same Primary Key?
MySQL gives an error because duplicate Primary Key values are not allowed.

## Part 2: Foreign Key

### Q6. What is a Foreign Key?
A Foreign Key is a column that links one table to the Primary Key of another table.

### Q7. Why do we use Foreign Keys?
They maintain relationships between tables and help protect data integrity.

### Q8. Create a Foreign Key between students and enrollments.
```sql
CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);
```

### Q9. Can a Foreign Key contain duplicate values?
Yes. Many rows can point to the same parent row.

### Q10. What happens if you insert a student_id that doesn't exist?
MySQL returns a foreign key constraint error.

## Part 3: Relationships

### Q11. What is a One-to-One relationship? Example?
One row in one table matches exactly one row in another table. Example: one person and one passport.

### Q12. What is a One-to-Many relationship? Example?
One row in one table relates to many rows in another table. Example: one student can have many enrollments.

### Q13. What is a Many-to-Many relationship? Example?
Many rows in one table can relate to many rows in another table. Example: students and courses.

### Q14. Which relationship exists between Students and Courses?
It is a Many-to-Many relationship.

### Q15. Why do we need a junction table?
Because it stores the relationship between two tables in a structured way.

## Part 4: INNER JOIN

### Q16. Display all students with their course names.
```sql
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;
```

### Q17. Display students with semester.
```sql
SELECT s.student_name, e.semester
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id;
```

### Q18. Display student name and course fee.
```sql
SELECT s.student_name, c.fee
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;
```

### Q19. Display all BSc CSIT students.
```sql
SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'BSc CSIT';
```

### Q20. Display students studying BIT.
```sql
SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'BIT';
```

## Part 5: LEFT JOIN

### Q21. What is LEFT JOIN?
LEFT JOIN returns all rows from the left table and matching rows from the right table.

### Q22. Display all students, even if they are not enrolled.
```sql
SELECT s.student_name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;
```

### Q23. Which students have no course?
```sql
SELECT s.student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enroll_id IS NULL;
```

### Q24. How is LEFT JOIN different from INNER JOIN?
LEFT JOIN keeps all rows from the left table, while INNER JOIN keeps only matching rows from both tables.

### Q25. Why is LEFT JOIN useful?
It helps find records that do not have a matching row in another table.

## Part 6: RIGHT JOIN

### Q26. Display all courses even if no student is enrolled.
```sql
SELECT c.course_name, s.student_name
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
LEFT JOIN students s ON e.student_id = s.student_id;
```

### Q27. Which courses have no students?
```sql
SELECT c.course_name
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
WHERE e.enroll_id IS NULL;
```

### Q28. Difference between LEFT and RIGHT JOIN?
LEFT JOIN keeps all rows from the left table; RIGHT JOIN keeps all rows from the right table.

### Q29. Can RIGHT JOIN return NULL values?
Yes, when there is no matching row on the other side.

### Q30. When would you use RIGHT JOIN?
When you want every row from the right table, even without a match.

## Part 7: SELF JOIN

### Q31. What is SELF JOIN?
A SELF JOIN is a join where a table is joined with itself.

### Q32. Display employee with manager.
```sql
SELECT e.name AS employee_name, m.name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;
```

### Q33. Find all employees managed by Alice.
```sql
SELECT e.name
FROM employees e
INNER JOIN employees m ON e.manager_id = m.id
WHERE m.name = 'Alice';
```

### Q34. Who reports directly to CEO?
```sql
SELECT e.name
FROM employees e
INNER JOIN employees m ON e.manager_id = m.id
WHERE m.name = 'CEO';
```

### Q35. Why is SELF JOIN needed?
It is useful for hierarchical data such as employee-manager relationships.

## Part 8: CROSS JOIN

### Q36. What is CROSS JOIN?
A CROSS JOIN returns every possible combination of rows from two tables.

### Q37. Display every student with every course.
```sql
SELECT s.student_name, c.course_name
FROM students s
CROSS JOIN courses c;
```

### Q38. If there are 4 students and 3 courses, how many rows will CROSS JOIN return?
12 rows.

### Q39. When should CROSS JOIN be avoided?
When the result set would become too large and unnecessary.

### Q40. Give one real-life example of CROSS JOIN.
Creating all possible combinations of products and colors.

## Part 9: Mixed JOIN Questions

### Q41. Display Student Name + Course Name.
```sql
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;
```

### Q42. Display Student Name + Semester.
```sql
SELECT s.student_name, e.semester
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id;
```

### Q43. Display Student Name + City + Course Name.
```sql
SELECT s.student_name, s.city, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;
```

### Q44. Display students from Kathmandu.
```sql
SELECT * FROM students
WHERE city = 'Kathmandu';
```

### Q45. Display courses with fee greater than 400000.
```sql
SELECT * FROM courses
WHERE fee > 400000;
```

### Q46. Display students studying in Semester 5.
```sql
SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
WHERE e.semester = 5;
```

### Q47. Display the number of students in each course.
```sql
SELECT c.course_name, COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
```

### Q48. Display the average course fee.
```sql
SELECT AVG(fee) AS average_fee
FROM courses;
```

### Q49. Display the highest course fee.
```sql
SELECT MAX(fee) AS highest_fee
FROM courses;
```

### Q50. Display all students sorted by course name.
```sql
SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY c.course_name;
```

## Part 10: Challenge Questions

### Q51. Create a Library database using three tables: Books, Members, Borrow.
Use `books`, `members`, and `borrow` tables with foreign keys between `borrow` and the other two tables.

### Q52. Find which member borrowed which book.
```sql
SELECT m.member_name, b.title
FROM borrow br
INNER JOIN members m ON br.member_id = m.member_id
INNER JOIN books b ON br.book_id = b.book_id;
```

### Q53. Display books that nobody borrowed.
```sql
SELECT b.title
FROM books b
LEFT JOIN borrow br ON b.book_id = br.book_id
WHERE br.borrow_id IS NULL;
```

### Q54. Display members who borrowed more than one book.
```sql
SELECT m.member_name, COUNT(*) AS total_borrowed
FROM borrow br
INNER JOIN members m ON br.member_id = m.member_id
GROUP BY m.member_id, m.member_name
HAVING COUNT(*) > 1;
```

### Q55. Find the most borrowed book.
```sql
SELECT b.title, COUNT(*) AS borrow_count
FROM borrow br
INNER JOIN books b ON br.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;
```

### Q56. Create an Online Shopping database.
Use `customers`, `orders`, and `products` tables.

### Q57. Display customer names with their orders.
```sql
SELECT c.customer_name, o.order_id, o.quantity, o.unit_price
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;
```

### Q58. Display products never ordered.
```sql
SELECT p.product_name
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;
```

### Q59. Find total order value for each customer.
```sql
SELECT c.customer_name, SUM(o.quantity * o.unit_price) AS total_order_value
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name;
```

### Q60. Explain the difference between INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN, SELF JOIN.
INNER JOIN returns only matching rows. LEFT JOIN returns all rows from the left table and matching rows from the right. RIGHT JOIN returns all rows from the right table and matching rows from the left. CROSS JOIN returns every possible combination. SELF JOIN joins a table to itself.

## Mini Project: University Management System

Use these tables: Students, Teachers, Courses, Departments, Enrollments.

1. Add 20 students.
2. Add 10 teachers.
3. Add 8 courses.
4. Enroll students into courses.
5. Display students with course names.
6. Display teachers with departments.
7. Find students who are not enrolled.
8. Find courses with no students.
9. Count students in each course.
10. Display the department with the most students.

### Suggested sequence

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

CREATE TABLE uni_students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    city VARCHAR(50),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE uni_courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    department_id INT,
    teacher_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE uni_enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester INT,
    FOREIGN KEY (student_id) REFERENCES uni_students(student_id),
    FOREIGN KEY (course_id) REFERENCES uni_courses(course_id)
);
```

```sql
SELECT us.student_name, uc.course_name
FROM uni_students us
INNER JOIN uni_enrollments ue ON us.student_id = ue.student_id
INNER JOIN uni_courses uc ON ue.course_id = uc.course_id;
```

```sql
SELECT t.teacher_name, d.department_name
FROM teachers t
INNER JOIN departments d ON t.department_id = d.department_id;
```

```sql
SELECT us.student_name
FROM uni_students us
LEFT JOIN uni_enrollments ue ON us.student_id = ue.student_id
WHERE ue.enroll_id IS NULL;
```

```sql
SELECT uc.course_name
FROM uni_courses uc
LEFT JOIN uni_enrollments ue ON uc.course_id = ue.course_id
WHERE ue.enroll_id IS NULL;
```

```sql
SELECT d.department_name, COUNT(*) AS total_students
FROM uni_students us
INNER JOIN departments d ON us.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_students DESC
LIMIT 1;
```
