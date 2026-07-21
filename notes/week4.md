# MySQL Practice Questions - Week 4

## Part 1: Views

### Q1. What is a View?
A View is a virtual table created from a SQL query.

### Q2. Why do we use Views?
They simplify complex queries and can improve readability and security.

### Q3. Create a view showing only customer names and cities.
```sql
CREATE VIEW customer_city_view AS
SELECT customer_name, city
FROM customers;
```

### Q4. Display data from the view.
```sql
SELECT * FROM customer_city_view;
```

### Q5. Delete a view.
```sql
DROP VIEW customer_city_view;
```

### Q6. Can a view contain data?
A view does not store data separately; it shows data from underlying tables.

### Q7. Difference between a Table and a View?
A table stores data physically, while a view stores only a query definition.

### Q8. Can we update data through a View?
Yes, in some cases if the view is updatable and meets MySQL rules.

### Q9. When should you use a View?
When you want reusable, simplified, or restricted access to data.

### Q10. Create a view showing orders with prices above 500.
```sql
CREATE VIEW expensive_orders_view AS
SELECT *
FROM orders
WHERE price > 500;
```

## Part 2: Indexes

### Q11. What is an Index?
An Index is a database structure that speeds up data retrieval.

### Q12. Why do we use Indexes?
They improve SELECT query performance.

### Q13. Create an index on `customer_name`.
```sql
CREATE INDEX idx_customer_name ON customers(customer_name);
```

### Q14. Delete an index.
```sql
DROP INDEX idx_customer_name ON customers;
```

### Q15. Does an index make INSERT faster or slower?
Slower, because the index also has to be updated.

### Q16. When should you avoid indexes?
Avoid them on small tables or columns that change very frequently.

### Q17. Difference between Primary Key and Index?
A Primary Key uniquely identifies a row; an index is mainly for faster searching.

### Q18. Can one table have multiple indexes?
Yes.

### Q19. Which columns should be indexed?
Columns used often in WHERE, JOIN, ORDER BY, and GROUP BY clauses.

### Q20. What are the disadvantages of indexes?
They use extra storage and can slow INSERT, UPDATE, and DELETE operations.

## Part 3: Stored Procedures

### Q21. What is a Stored Procedure?
A Stored Procedure is a saved SQL program that can be executed later.

### Q22. Why use Stored Procedures?
They make repeated tasks easier and keep SQL logic reusable.

### Q23. Create a procedure to display all customers.
```sql
DELIMITER $$
CREATE PROCEDURE show_customers()
BEGIN
    SELECT * FROM customers;
END $$
DELIMITER ;
```

### Q24. Execute the procedure.
```sql
CALL show_customers();
```

### Q25. Delete the procedure.
```sql
DROP PROCEDURE show_customers;
```

### Q26. Create a procedure that accepts a customer ID.
```sql
DELIMITER $$
CREATE PROCEDURE customer_orders(IN p_customer_id INT)
BEGIN
    SELECT * FROM orders WHERE customer_id = p_customer_id;
END $$
DELIMITER ;
```

### Q27. Return orders for that customer.
```sql
CALL customer_orders(1);
```

### Q28. Difference between Procedure and Function?
A procedure performs actions and may return multiple results; a function returns a single value.

### Q29. Can procedures modify data?
Yes.

### Q30. Real-life use of Stored Procedures.
Bank deposits, payroll updates, and order processing.

## Part 4: SQL Functions

### Q31. Difference between built-in and user-defined functions.
Built-in functions are provided by MySQL, while user-defined functions are created by developers.

### Q32. Find the length of a customer's name.
```sql
SELECT LENGTH(customer_name) FROM customers;
```

### Q33. Convert a name to uppercase.
```sql
SELECT UPPER(customer_name) FROM customers;
```

### Q34. Round a decimal number.
```sql
SELECT ROUND(123.456, 2);
```

### Q35. Display today's date.
```sql
SELECT CURDATE();
```

### Q36. Calculate the total order amount (`price × quantity`).
```sql
SELECT order_id, price * quantity AS total_amount
FROM orders;
```

### Q37. Find the maximum salary.
```sql
SELECT MAX(salary) FROM employees;
```

### Q38. Find the minimum salary.
```sql
SELECT MIN(salary) FROM employees;
```

### Q39. Find the average salary.
```sql
SELECT AVG(salary) FROM employees;
```

### Q40. Count employees in each department.
```sql
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;
```

## Part 5: Triggers

### Q41. What is a Trigger?
A Trigger is a database action that runs automatically when an event happens.

### Q42. Types of triggers in MySQL.
BEFORE INSERT, AFTER INSERT, BEFORE UPDATE, AFTER UPDATE, BEFORE DELETE, AFTER DELETE.

### Q43. Create a trigger that logs deleted customers.
```sql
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
```

### Q44. Create a trigger before inserting an order.
```sql
DELIMITER $$
CREATE TRIGGER before_order_insert
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    SET NEW.order_date = CURDATE();
END $$
DELIMITER ;
```

### Q45. Difference between BEFORE and AFTER triggers.
BEFORE triggers run before the event; AFTER triggers run after the event.

### Q46. Delete a trigger.
```sql
DROP TRIGGER before_order_insert;
```

### Q47. Why use triggers?
To automate logging, validation, and data changes.

### Q48. Real-life example of triggers.
Automatically updating stock after an order is placed.

### Q49. Can one table have multiple triggers?
Yes, for different trigger events.

### Q50. When should triggers be avoided?
When business logic becomes too complex or hard to maintain.

## Part 6: Transactions

### Q51. What is a Transaction?
A Transaction is a group of SQL operations executed as one unit.

### Q52. Explain ACID properties.
Atomicity, Consistency, Isolation, and Durability.

### Q53. Start a transaction.
```sql
START TRANSACTION;
```

### Q54. Commit a transaction.
```sql
COMMIT;
```

### Q55. Rollback a transaction.
```sql
ROLLBACK;
```

### Q56. Difference between COMMIT and ROLLBACK.
COMMIT saves changes; ROLLBACK cancels changes.

### Q57. Bank transfer example using transactions.
Deduct money from one account and add it to another inside one transaction.

### Q58. What happens if a transaction fails?
The changes are not saved if you rollback.

### Q59. What is Savepoint?
A Savepoint is a point inside a transaction that you can roll back to.

### Q60. Create and rollback to a savepoint.
```sql
START TRANSACTION;
UPDATE accounts SET balance = balance - 1000 WHERE account_id = 1;
SAVEPOINT sp1;
UPDATE accounts SET balance = balance + 1000 WHERE account_id = 2;
ROLLBACK TO sp1;
COMMIT;
```

## Part 7: Subqueries

### Q61. What is a Subquery?
A Subquery is a query inside another query.

### Q62. Find customers with orders above the average order value.
```sql
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE price * quantity > (
        SELECT AVG(price * quantity) FROM orders
    )
);
```

### Q63. Find employees earning more than the average salary.
```sql
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary) FROM employees
);
```

### Q64. Find products ordered by customers from Kathmandu.
```sql
SELECT product
FROM orders
WHERE customer_id IN (
    SELECT customer_id FROM customers WHERE city = 'Kathmandu'
);
```

### Q65. Difference between Subquery and JOIN.
A JOIN combines tables directly; a subquery nests one query inside another.

### Q66. Can a subquery return multiple rows?
Yes.

### Q67. Use `IN` with a subquery.
```sql
SELECT * FROM orders
WHERE customer_id IN (SELECT customer_id FROM customers WHERE city = 'Kathmandu');
```

### Q68. Use `EXISTS`.
```sql
SELECT * FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);
```

### Q69. Use `NOT EXISTS`.
```sql
SELECT * FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);
```

### Q70. Nested subquery challenge.
Find customers who placed orders higher than the average order value.

## Part 8: Common Table Expressions (CTEs)

### Q71. What is a CTE?
A CTE is a temporary named result set defined with `WITH`.

### Q72. Create a simple CTE.
```sql
WITH customer_orders AS (
    SELECT * FROM orders
)
SELECT * FROM customer_orders;
```

### Q73. Find the top 5 highest-paid employees using a CTE.
```sql
WITH ranked_employees AS (
    SELECT employee_name, salary,
           ROW_NUMBER() OVER (ORDER BY salary DESC) AS rn
    FROM employees
)
SELECT *
FROM ranked_employees
WHERE rn <= 5;
```

### Q74. Difference between CTE and Subquery.
A CTE is named and easier to read; a subquery is embedded directly inside a query.

### Q75. When should you use a CTE?
When a query becomes complex and you want better readability.

## Part 9: Window Functions

### Q76. What is a Window Function?
A Window Function performs calculations across a set of rows related to the current row.

### Q77. Assign row numbers using `ROW_NUMBER()`.
```sql
SELECT employee_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS row_num
FROM employees;
```

### Q78. Rank employees by salary using `RANK()`.
```sql
SELECT employee_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;
```

### Q79. Use `DENSE_RANK()`.
```sql
SELECT employee_name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_salary_rank
FROM employees;
```

### Q80. Show the previous salary using `LAG()`.
```sql
SELECT employee_name, salary,
       LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employees;
```

### Q81. Show the next salary using `LEAD()`.
```sql
SELECT employee_name, salary,
       LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;
```

### Q82. Calculate a running total using `SUM() OVER()`.
```sql
SELECT employee_name, salary,
       SUM(salary) OVER (ORDER BY salary) AS running_total
FROM employees;
```

### Q83. Difference between `RANK()` and `DENSE_RANK()`.
`RANK()` skips numbers after ties; `DENSE_RANK()` does not.

### Q84. Difference between `GROUP BY` and Window Functions.
`GROUP BY` collapses rows into groups; window functions keep each row and add calculations.

### Q85. Find the second-highest salary using a Window Function.
```sql
SELECT salary
FROM (
    SELECT salary, DENSE_RANK() OVER (ORDER BY salary DESC) AS rnk
    FROM employees
) AS ranked
WHERE rnk = 2;
```

## Part 10: Database Design

### Q86. What is Database Normalization?
Normalization is the process of organizing data to reduce duplication and improve integrity.

### Q87. Explain 1NF.
1NF means each column contains atomic values and each row is unique.

### Q88. Explain 2NF.
2NF means the table is in 1NF and all non-key columns depend on the full primary key.

### Q89. Explain 3NF.
3NF means the table is in 2NF and non-key columns do not depend on other non-key columns.

### Q90. What is denormalization?
Denormalization adds controlled redundancy to improve read performance.

### Q91. Difference between OLTP and OLAP.
OLTP is for day-to-day transactions; OLAP is for analysis and reporting.

### Q92. Design a Hospital Management Database.
Use tables like patients, doctors, appointments, bills, and prescriptions.

### Q93. Design an E-commerce Database.
Use tables like customers, products, orders, order_items, and payments.

### Q94. Design a Social Media Database.
Use tables like users, posts, comments, likes, and follows.

### Q95. Design a Banking Database.
Use tables like customers, accounts, transactions, loans, and branches.

## Part 11: Performance & Optimization

### Q96. Why is query optimization important?
It makes queries run faster and reduces server load.

### Q97. What is `EXPLAIN` used for?
It shows how MySQL will execute a query.

### Q98. How do indexes improve performance?
They reduce the amount of data MySQL must scan.

### Q99. Write a query to retrieve the top 10 customers by total spending.
```sql
SELECT customer_id, SUM(price * quantity) AS total_spending
FROM orders
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;
```

### Q100. You have a table with 10 million rows. How would you optimize a query filtering by `customer_name`?
Add an index on `customer_name`, inspect the plan with `EXPLAIN`, and avoid unnecessary full table scans.

## Mini Projects

### Project 1: Banking System

Tables:

- Customers
- Accounts
- Transactions

Tasks:

- Transfer money using transactions.
- Log transfers using triggers.
- Create views for account summaries.
- Find top customers by balance.
- Use procedures for deposits and withdrawals.

### Project 2: E-commerce System

Tables:

- Customers
- Products
- Orders
- Order_Items
- Payments

Tasks:

- Display order history.
- Calculate monthly sales.
- Rank top-selling products.
- Create views for inventory.
- Use triggers to update stock automatically.

### Project 3: Employee Payroll

Tables:

- Employees
- Departments
- Salaries

Tasks:

- Calculate payroll.
- Rank employees by salary.
- Find department averages.
- Create salary reports using views.
- Use procedures for salary updates.
