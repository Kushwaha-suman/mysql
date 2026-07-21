-- Week 4 Mini Projects

-- Project 1: Banking System
CREATE TABLE bank_customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    account_number VARCHAR(30),
    balance DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES bank_customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    from_account_id INT,
    to_account_id INT,
    amount DECIMAL(12,2),
    transaction_date DATE,
    FOREIGN KEY (from_account_id) REFERENCES accounts(account_id),
    FOREIGN KEY (to_account_id) REFERENCES accounts(account_id)
);

CREATE VIEW account_summary_view AS
SELECT c.customer_name, a.account_number, a.balance
FROM bank_customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;

-- Project 2: E-commerce System
CREATE TABLE shop_customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    payment_date DATE
);

CREATE VIEW inventory_view AS
SELECT product_name, quantity
FROM order_items;

-- Project 3: Employee Payroll
CREATE TABLE payroll_departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

CREATE TABLE payroll_employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department_id INT,
    salary DECIMAL(12,2),
    FOREIGN KEY (department_id) REFERENCES payroll_departments(department_id)
);

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    basic_salary DECIMAL(12,2),
    allowance DECIMAL(12,2),
    deduction DECIMAL(12,2),
    FOREIGN KEY (employee_id) REFERENCES payroll_employees(employee_id)
);

CREATE VIEW salary_report_view AS
SELECT e.employee_name, d.department_name, s.basic_salary, s.allowance, s.deduction
FROM payroll_employees e
INNER JOIN payroll_departments d ON e.department_id = d.department_id
INNER JOIN salaries s ON e.employee_id = s.employee_id;
