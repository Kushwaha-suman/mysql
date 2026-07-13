CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

CREATE TABLE IF NOT EXISTS books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    publisher VARCHAR(100),
    category VARCHAR(100)
);

INSERT INTO books (title, author, price, quantity, publisher, category)
VALUES
('Database System Concepts', 'Silberschatz', 1200.00, 8, 'McGraw-Hill', 'Database'),
('Clean Code', 'Robert C. Martin', 1500.00, 4, 'Prentice Hall', 'Programming'),
('Introduction to Algorithms', 'CLRS', 1800.00, 6, 'MIT Press', 'Algorithms'),
('JavaScript: The Good Parts', 'Douglas Crockford', 900.00, 3, 'O Reilly', 'Programming'),
('MySQL Cookbook', 'Paul DuBois', 1100.00, 10, 'O Reilly', 'Database'),
('Operating System Concepts', 'Silberschatz', 1300.00, 7, 'Wiley', 'Computer Science'),
('Head First SQL', 'Lynn Beighley', 1000.00, 5, 'O Reilly', 'Database'),
('Python Crash Course', 'Eric Matthes', 1400.00, 9, 'No Starch Press', 'Programming'),
('The Pragmatic Programmer', 'Andrew Hunt', 1600.00, 2, 'Addison-Wesley', 'Programming'),
('Computer Networks', 'Andrew S. Tanenbaum', 1700.00, 6, 'Pearson', 'Networking');

SELECT * FROM books;
UPDATE books SET price = 1250.00 WHERE title = 'Database System Concepts';
DELETE FROM books WHERE title = 'JavaScript: The Good Parts';
SELECT title FROM books;
SELECT * FROM books WHERE quantity > 5;

DELETE FROM books;
DROP TABLE books;