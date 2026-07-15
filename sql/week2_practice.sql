CREATE DATABASE IF NOT EXISTS college;
USE college;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    course VARCHAR(50),
    marks INT
);

INSERT INTO students (name, age, city, course, marks)
VALUES
('Suman',20,'Kathmandu','BSc CSIT',85),
('Ram',22,'Pokhara','BCA',75),
('Hari',19,'Biratnagar','BSc CSIT',92),
('Sita',21,'Kathmandu','BIM',68),
('Gita',20,'Butwal','BCA',80),
('Rita',23,'Janakpur','BSc CSIT',95),
('Mohan',18,'Pokhara','BIT',60),
('Anita',22,'Kathmandu','BIT',78),
('Krishna',21,'Butwal','BCA',88),
('Sunita',19,'Biratnagar','BSc CSIT',73);

SELECT * FROM students;
SELECT * FROM students WHERE age = 20;
SELECT * FROM students WHERE age > 20;
SELECT * FROM students WHERE age < 20;
SELECT * FROM students WHERE marks > 80;
SELECT * FROM students WHERE marks < 70;
SELECT * FROM students WHERE city = 'Kathmandu';
SELECT * FROM students WHERE course = 'BCA';
SELECT * FROM students WHERE age <> 20;
SELECT * FROM students WHERE marks = 85;

SELECT * FROM students WHERE city = 'Kathmandu' AND marks > 80;
SELECT * FROM students WHERE city = 'Pokhara' AND age < 20;
SELECT * FROM students WHERE course = 'BCA' OR course = 'BIT';
SELECT * FROM students WHERE age BETWEEN 20 AND 22;
SELECT * FROM students WHERE city <> 'Kathmandu';
SELECT * FROM students WHERE course = 'BSc CSIT' AND marks > 90;
SELECT * FROM students WHERE city = 'Butwal' OR city = 'Biratnagar';
SELECT * FROM students WHERE age > 20 AND course = 'BCA';
SELECT * FROM students WHERE marks > 70 AND marks < 90;
SELECT * FROM students WHERE city = 'Kathmandu' AND course = 'BIT';

SELECT * FROM students ORDER BY name ASC;
SELECT * FROM students ORDER BY name DESC;
SELECT * FROM students ORDER BY marks ASC;
SELECT * FROM students ORDER BY marks DESC;
SELECT * FROM students ORDER BY age;
SELECT * FROM students ORDER BY city;
SELECT * FROM students ORDER BY course, marks;
SELECT * FROM students ORDER BY marks DESC LIMIT 1;
SELECT * FROM students ORDER BY age ASC LIMIT 1;
SELECT * FROM students ORDER BY age, name;

SELECT * FROM students WHERE name LIKE 'S%';
SELECT * FROM students WHERE name LIKE '%a';
SELECT * FROM students WHERE city LIKE 'K%';
SELECT * FROM students WHERE course LIKE '%CSIT%';
SELECT * FROM students WHERE name LIKE '%i%';
SELECT * FROM students WHERE name LIKE '____';
SELECT * FROM students WHERE name LIKE 'R%';
SELECT * FROM students WHERE city LIKE '%pur';
SELECT * FROM students WHERE name LIKE '%it%';
SELECT * FROM students WHERE course LIKE 'B%';

SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM students WHERE city = 'Kathmandu';
SELECT COUNT(*) FROM students WHERE course = 'BCA';
SELECT SUM(marks) FROM students;
SELECT SUM(marks) FROM students WHERE course = 'BSc CSIT';
SELECT AVG(marks) FROM students;
SELECT AVG(age) FROM students;
SELECT AVG(marks) FROM students WHERE city = 'Kathmandu';
SELECT MAX(marks) FROM students;
SELECT * FROM students ORDER BY age DESC LIMIT 1;
SELECT MIN(marks) FROM students;
SELECT * FROM students ORDER BY age ASC LIMIT 1;

SELECT city, COUNT(*) AS total_students FROM students GROUP BY city;
SELECT course, COUNT(*) AS total_students FROM students GROUP BY course;
SELECT course, AVG(marks) AS average_marks FROM students GROUP BY course;
SELECT course, MAX(marks) AS highest_marks FROM students GROUP BY course;
SELECT city, MIN(marks) AS lowest_marks FROM students GROUP BY city;
SELECT city, SUM(marks) AS total_marks FROM students GROUP BY city;
SELECT course, COUNT(*) AS total_students FROM students GROUP BY course HAVING COUNT(*) > 2;
SELECT city, AVG(marks) AS average_marks FROM students GROUP BY city HAVING AVG(marks) > 80;