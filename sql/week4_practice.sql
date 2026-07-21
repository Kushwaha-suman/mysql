CREATE DATABASE IF NOT EXISTS college;
USE college;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS deleted_customers_log;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS orders;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product VARCHAR(100),
    price DECIMAL(10,2),
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2),
    manager_id INT
);

INSERT INTO customers (customer_name, city)
VALUES
('Suman', 'Kathmandu'),
('Ram', 'Pokhara'),
('Hari', 'Butwal'),
('Sita', 'Kathmandu'),
('Gita', 'Lalitpur');

INSERT INTO products (product_name, price)
VALUES
('Laptop', 90000),
('Mouse', 1500),
('Keyboard', 2500),
('Headphones', 4000),
('Monitor', 22000);

INSERT INTO orders (customer_id, product, price, quantity, order_date)
VALUES
(1, 'Laptop', 90000, 1, '2026-07-01'),
(1, 'Mouse', 1500, 2, '2026-07-02'),
(2, 'Keyboard', 2500, 1, '2026-07-03'),
(3, 'Headphones', 4000, 3, '2026-07-04'),
(4, 'Monitor', 22000, 1, '2026-07-05');

INSERT INTO employees (employee_name, department, salary, manager_id)
VALUES
('CEO', 'Management', 200000, NULL),
('Alice', 'IT', 120000, 1),
('Bob', 'IT', 110000, 1),
('John', 'HR', 80000, 1),
('Mina', 'Finance', 95000, 1),
('Rita', 'IT', 105000, 2),
('Kiran', 'Finance', 90000, 4),
('Suresh', 'HR', 85000, 3);

-- Part 1: Views
CREATE VIEW customer_city_view AS
SELECT customer_name, city
FROM customers;

SELECT * FROM customer_city_view;

DROP VIEW customer_city_view;

CREATE VIEW expensive_orders_view AS
SELECT *
FROM orders
WHERE price > 500;

SELECT * FROM expensive_orders_view;

-- Part 2: Indexes
CREATE INDEX idx_customer_name ON customers(customer_name);
DROP INDEX idx_customer_name ON customers;

-- Part 3: Stored Procedures
DELIMITER $$
CREATE PROCEDURE show_customers()
BEGIN
    SELECT * FROM customers;
END $$
DELIMITER ;

CALL show_customers();
DROP PROCEDURE show_customers;

DELIMITER $$
CREATE PROCEDURE customer_orders(IN p_customer_id INT)
BEGIN
    SELECT * FROM orders WHERE customer_id = p_customer_id;
END $$
DELIMITER ;

CALL customer_orders(1);
DROP PROCEDURE customer_orders;

-- Part 4: SQL Functions
SELECT LENGTH(customer_name) AS name_length FROM customers;
SELECT UPPER(customer_name) AS upper_name FROM customers;
SELECT ROUND(123.456, 2) AS rounded_value;
SELECT CURDATE() AS today_date;
SELECT order_id, price * quantity AS total_amount FROM orders;
SELECT MAX(salary) AS max_salary FROM employees;
SELECT MIN(salary) AS min_salary FROM employees;
SELECT AVG(salary) AS avg_salary FROM employees;
SELECT department, COUNT(*) AS total_employees FROM employees GROUP BY department;

-- Part 5: Triggers
CREATE TABLE deleted_customers_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    customer_name VARCHAR(100),
    deleted_at DATETIME
);

DELIMITER $$
CREATE TRIGGER after_customer_delete
AFTER DELETE ON customers
FOR EACH ROW
BEGIN
    INSERT INTO deleted_customers_log (customer_id, customer_name, deleted_at)
    VALUES (OLD.customer_id, OLD.customer_name, NOW());
END $$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER before_order_insert
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    SET NEW.order_date = CURDATE();
END $$
DELIMITER ;

-- Part 6: Transactions
START TRANSACTION;
UPDATE customers SET city = 'Updated City' WHERE customer_id = 1;
SAVEPOINT sp1;
UPDATE customers SET city = 'Rolled Back City' WHERE customer_id = 2;
ROLLBACK TO sp1;
COMMIT;

-- Part 7: Subqueries
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE price * quantity > (
        SELECT AVG(price * quantity) FROM orders
    )
);

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary) FROM employees
);

SELECT product
FROM orders
WHERE customer_id IN (
    SELECT customer_id FROM customers WHERE city = 'Kathmandu'
);

SELECT * FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);

SELECT * FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);

-- Part 8: CTEs
WITH customer_orders AS (
    SELECT * FROM orders
)
SELECT * FROM customer_orders;

WITH ranked_employees AS (
    SELECT employee_name, salary,
           ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn
    FROM employees
)
SELECT *
FROM ranked_employees
WHERE rn <= 5;

-- Part 9: Window Functions
SELECT employee_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;

SELECT employee_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

SELECT employee_name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;

SELECT employee_name, salary,
       LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employees;

SELECT employee_name, salary,
       LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;

SELECT employee_name, salary,
       SUM(salary) OVER (ORDER BY salary) AS running_total
FROM employees;

SELECT salary
FROM (
    SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
) AS ranked
WHERE rnk = 2;

SELECT customer_id, SUM(price * quantity) AS total_spending
FROM orders
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;

-- Part 10: Optimization example
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
EXPLAIN SELECT * FROM orders WHERE customer_id = 1;
