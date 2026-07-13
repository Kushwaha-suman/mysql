CREATE DATABASE IF NOT EXISTS college;
USE college;

SHOW DATABASES;
SHOW TABLES;

CREATE TABLE IF NOT EXISTS students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    city VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

DESCRIBE students;

INSERT INTO students (name, age, city, email)
VALUES ('Suman', 20, 'Kathmandu', 'suman@example.com');

INSERT INTO students (name, age, city, email)
VALUES
('Suman', 20, 'Kathmandu', 'suman@example.com'),
('Ram', 21, 'Pokhara', 'ram@example.com'),
('Hari', 18, 'Biratnagar', 'hari@example.com'),
('Sita', 19, 'Janakpur', 'sita@example.com'),
('Gita', 22, 'Butwal', 'gita@example.com');

INSERT INTO students (name, age)
VALUES ('Mina', 19);

SELECT * FROM students;
SELECT name FROM students;
SELECT age, city FROM students;
SELECT * FROM students WHERE age = 20;
SELECT * FROM students WHERE age > 20;
SELECT * FROM students WHERE age < 20;
SELECT * FROM students WHERE name = 'Ram';
SELECT * FROM students WHERE city <> 'Kathmandu';
SELECT * FROM students LIMIT 3;
SELECT * FROM students ORDER BY age;

UPDATE students SET age = 25 WHERE name = 'Ram';
UPDATE students SET city = 'Lalitpur' WHERE name = 'Sita';
UPDATE students SET email = 'newemail@example.com' WHERE name = 'Suman';
UPDATE students SET age = age + 1;

DELETE FROM students WHERE name = 'Hari';
DELETE FROM students WHERE id = 4;

-- Use carefully when practicing. These remove everything.
-- DELETE FROM students;
-- DROP TABLE students;
-- DROP DATABASE college;