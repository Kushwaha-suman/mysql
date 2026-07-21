CREATE DATABASE IF NOT EXISTS college;
USE college;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS borrow;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS uni_enrollments;
DROP TABLE IF EXISTS uni_courses;
DROP TABLE IF EXISTS teachers;
DROP TABLE IF EXISTS uni_students;
DROP TABLE IF EXISTS departments;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    fee INT
);

CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students (student_name, city)
VALUES
('Suman', 'Kathmandu'),
('Ram', 'Pokhara'),
('Hari', 'Butwal'),
('Sita', 'Janakpur'),
('Nisha', 'Lalitpur');

INSERT INTO courses (course_name, fee)
VALUES
('BSc CSIT', 500000),
('BCA', 400000),
('BIT', 350000),
('BIM', 300000);

INSERT INTO enrollments (student_id, course_id, semester)
VALUES
(1, 1, 5),
(1, 2, 5),
(2, 2, 4),
(3, 3, 2),
(4, 1, 3);

SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT s.student_name, e.semester
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id;

SELECT s.student_name, c.fee
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'BSc CSIT';

SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'BIT';

SELECT s.student_name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

SELECT s.student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enroll_id IS NULL;

SELECT c.course_name, s.student_name
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
LEFT JOIN students s ON e.student_id = s.student_id;

SELECT c.course_name
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id
WHERE e.enroll_id IS NULL;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees (id, name, manager_id)
VALUES
(1, 'CEO', NULL),
(2, 'Alice', 1),
(3, 'Bob', 1),
(4, 'John', 2);

SELECT e.name AS employee_name, m.name AS manager_name
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.id;

SELECT e.name
FROM employees e
INNER JOIN employees m ON e.manager_id = m.id
WHERE m.name = 'Alice';

SELECT e.name
FROM employees e
INNER JOIN employees m ON e.manager_id = m.id
WHERE m.name = 'CEO';

SELECT s.student_name, c.course_name
FROM students s
CROSS JOIN courses c;

SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT s.student_name, e.semester
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id;

SELECT s.student_name, s.city, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

SELECT * FROM students
WHERE city = 'Kathmandu';

SELECT * FROM courses
WHERE fee > 400000;

SELECT s.student_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
WHERE e.semester = 5;

SELECT c.course_name, COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT AVG(fee) AS average_fee
FROM courses;

SELECT MAX(fee) AS highest_fee
FROM courses;

SELECT s.student_name, c.course_name
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY c.course_name;

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(100)
);

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100)
);

CREATE TABLE borrow (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO books (title, author)
VALUES
('Clean Code', 'Robert C. Martin'),
('The Pragmatic Programmer', 'Andrew Hunt'),
('Database System Concepts', 'Silberschatz'),
('You Don''t Know JS', 'Kyle Simpson');

INSERT INTO members (member_name)
VALUES
('Rita'),
('Mohan'),
('Anita');

INSERT INTO borrow (book_id, member_id, borrow_date, return_date)
VALUES
(1, 1, '2026-07-01', '2026-07-10'),
(2, 1, '2026-07-05', NULL),
(3, 2, '2026-07-08', NULL);

SELECT m.member_name, b.title
FROM borrow br
INNER JOIN members m ON br.member_id = m.member_id
INNER JOIN books b ON br.book_id = b.book_id;

SELECT b.title
FROM books b
LEFT JOIN borrow br ON b.book_id = br.book_id
WHERE br.borrow_id IS NULL;

SELECT m.member_name, COUNT(*) AS total_borrowed
FROM borrow br
INNER JOIN members m ON br.member_id = m.member_id
GROUP BY br.member_id, m.member_name
HAVING COUNT(*) > 1;

SELECT b.title, COUNT(*) AS borrow_count
FROM borrow br
INNER JOIN books b ON br.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    unit_price INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_name)
VALUES
('Suresh'),
('Puja'),
('Kiran');

INSERT INTO products (product_name, price)
VALUES
('Laptop', 90000),
('Mouse', 1500),
('Keyboard', 2500),
('Headphones', 4000);

INSERT INTO orders (customer_id, product_id, quantity, unit_price, order_date)
VALUES
(1, 1, 1, 90000, '2026-07-02'),
(1, 2, 2, 1500, '2026-07-03'),
(2, 3, 1, 2500, '2026-07-04');

SELECT c.customer_name, o.order_id, o.quantity, o.unit_price
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

SELECT p.product_name
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_id IS NULL;

SELECT c.customer_name, SUM(o.quantity * o.unit_price) AS total_order_value
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Mini Project: University Management System
-- Step 1: Create the base tables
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

-- Step 2: Add sample data
INSERT INTO departments (department_name)
VALUES
('Computer Science'),
('Management'),
('Science'),
('Arts');

INSERT INTO uni_students (student_name, city, department_id)
VALUES
-- Step 3: Display students with course names
('Suman', 'Kathmandu', 1),
('Ram', 'Pokhara', 1),
('Hari', 'Butwal', 2),
('Sita', 'Janakpur', 2),
('Gita', 'Biratnagar', 3),
-- Step 4: Display teachers with departments
SELECT t.teacher_name, d.department_name
FROM teachers t
INNER JOIN departments d ON t.department_id = d.department_id;

-- Step 5: Find students who are not enrolled
SELECT us.student_name
FROM uni_students us
LEFT JOIN uni_enrollments ue ON us.student_id = ue.student_id
WHERE ue.enroll_id IS NULL;

-- Step 6: Find courses with no students
SELECT uc.course_name
FROM uni_courses uc
LEFT JOIN uni_enrollments ue ON uc.course_id = ue.course_id
WHERE ue.enroll_id IS NULL;

-- Step 7: Count students in each course
SELECT uc.course_name, COUNT(DISTINCT ue.student_id) AS total_students
FROM uni_courses uc
LEFT JOIN uni_enrollments ue ON uc.course_id = ue.course_id
GROUP BY uc.course_id, uc.course_name;

-- Step 8: Display the department with the most students
SELECT d.department_name, COUNT(*) AS total_students
FROM uni_students us
INNER JOIN departments d ON us.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_students DESC
LIMIT 1;
('Ms. Lama', 2),
('Mr. Poudel', 3);

INSERT INTO uni_courses (course_name, department_id, teacher_id)
VALUES
('Data Structures', 1, 1),
('Database Systems', 1, 2),
('Accounting', 2, 3),
('Marketing', 2, 4),
('Physics', 3, 5),
('Chemistry', 3, 6),
('English', 4, 7),
('Networks', 1, 8);

INSERT INTO uni_enrollments (student_id, course_id, semester)
VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(4, 4, 2),
(5, 5, 1),
(6, 1, 3),
(7, 6, 2),
(8, 3, 1),
(9, 8, 4),
(10, 7, 1),
(11, 1, 2),
(12, 4, 3),
(13, 5, 2),
(14, 7, 1),
(15, 2, 4),
(16, 6, 2),
(17, 8, 3),
(18, 1, 1),
(19, 7, 2),
(20, 3, 4);

SELECT us.student_name, uc.course_name
FROM uni_students us
INNER JOIN uni_enrollments ue ON us.student_id = ue.student_id
INNER JOIN uni_courses uc ON ue.course_id = uc.course_id;

SELECT t.teacher_name, d.department_name
FROM teachers t
INNER JOIN departments d ON t.department_id = d.department_id;

SELECT us.student_name
FROM uni_students us
LEFT JOIN uni_enrollments ue ON us.student_id = ue.student_id
WHERE ue.enroll_id IS NULL;

SELECT uc.course_name
FROM uni_courses uc
LEFT JOIN uni_enrollments ue ON uc.course_id = ue.course_id
WHERE ue.enroll_id IS NULL;

SELECT uc.course_name, COUNT(DISTINCT ue.student_id) AS total_students
FROM uni_courses uc
LEFT JOIN uni_enrollments ue ON uc.course_id = ue.course_id
GROUP BY uc.course_id, uc.course_name;

SELECT d.department_name, COUNT(*) AS total_students
FROM uni_students us
INNER JOIN departments d ON us.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_students DESC
LIMIT 1;
