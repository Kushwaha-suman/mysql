# MySQL Practice Questions - Week 2

## Sample Table

```sql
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
```

## Part 1: WHERE Clause (Filtering)

### Q1. Display all students.
```sql
SELECT * FROM students;
```

### Q2. Display students whose age is 20.
```sql
SELECT * FROM students
WHERE age = 20;
```

### Q3. Display students older than 20.
```sql
SELECT * FROM students
WHERE age > 20;
```

### Q4. Display students younger than 20.
```sql
SELECT * FROM students
WHERE age < 20;
```

### Q5. Display students whose marks are greater than 80.
```sql
SELECT * FROM students
WHERE marks > 80;
```

### Q6. Display students whose marks are less than 70.
```sql
SELECT * FROM students
WHERE marks < 70;
```

### Q7. Display students from Kathmandu.
```sql
SELECT * FROM students
WHERE city = 'Kathmandu';
```

### Q8. Display students studying BCA.
```sql
SELECT * FROM students
WHERE course = 'BCA';
```

### Q9. Display students whose age is not 20.
```sql
SELECT * FROM students
WHERE age <> 20;
```

### Q10. Display students whose marks are 85.
```sql
SELECT * FROM students
WHERE marks = 85;
```

## Part 2: AND, OR, NOT

### Q11. Find students from Kathmandu with marks above 80.
```sql
SELECT * FROM students
WHERE city = 'Kathmandu' AND marks > 80;
```

### Q12. Find students from Pokhara whose age is below 20.
```sql
SELECT * FROM students
WHERE city = 'Pokhara' AND age < 20;
```

### Q13. Find students studying BCA or BIT.
```sql
SELECT * FROM students
WHERE course = 'BCA' OR course = 'BIT';
```

### Q14. Find students whose age is between 20 and 22.
```sql
SELECT * FROM students
WHERE age BETWEEN 20 AND 22;
```

### Q15. Find students who are not from Kathmandu.
```sql
SELECT * FROM students
WHERE city <> 'Kathmandu';
```

### Q16. Find students whose course is BSc CSIT and marks are above 90.
```sql
SELECT * FROM students
WHERE course = 'BSc CSIT' AND marks > 90;
```

### Q17. Find students from Butwal or Biratnagar.
```sql
SELECT * FROM students
WHERE city = 'Butwal' OR city = 'Biratnagar';
```

### Q18. Find students older than 20 and studying BCA.
```sql
SELECT * FROM students
WHERE age > 20 AND course = 'BCA';
```

### Q19. Find students with marks greater than 70 but less than 90.
```sql
SELECT * FROM students
WHERE marks > 70 AND marks < 90;
```

### Q20. Find students whose city is Kathmandu and course is BIT.
```sql
SELECT * FROM students
WHERE city = 'Kathmandu' AND course = 'BIT';
```

## Part 3: ORDER BY (Sorting)

### Q21. Display students sorted by name (A-Z).
```sql
SELECT * FROM students
ORDER BY name ASC;
```

### Q22. Display students sorted by name (Z-A).
```sql
SELECT * FROM students
ORDER BY name DESC;
```

### Q23. Sort students by marks (lowest to highest).
```sql
SELECT * FROM students
ORDER BY marks ASC;
```

### Q24. Sort students by marks (highest to lowest).
```sql
SELECT * FROM students
ORDER BY marks DESC;
```

### Q25. Sort students by age.
```sql
SELECT * FROM students
ORDER BY age;
```

### Q26. Sort students by city.
```sql
SELECT * FROM students
ORDER BY city;
```

### Q27. Sort students by course and then marks.
```sql
SELECT * FROM students
ORDER BY course, marks;
```

### Q28. Display the top scorer.
```sql
SELECT * FROM students
ORDER BY marks DESC
LIMIT 1;
```

### Q29. Display the youngest student.
```sql
SELECT * FROM students
ORDER BY age ASC
LIMIT 1;
```

### Q30. Display students sorted by age and name.
```sql
SELECT * FROM students
ORDER BY age, name;
```

## Part 4: LIKE (Pattern Matching)

### Q31. Find students whose name starts with 'S'.
```sql
SELECT * FROM students
WHERE name LIKE 'S%';
```

### Q32. Find students whose name ends with 'a'.
```sql
SELECT * FROM students
WHERE name LIKE '%a';
```

### Q33. Find students whose city starts with 'K'.
```sql
SELECT * FROM students
WHERE city LIKE 'K%';
```

### Q34. Find students whose course contains "CSIT".
```sql
SELECT * FROM students
WHERE course LIKE '%CSIT%';
```

### Q35. Find students whose names contain the letter 'i'.
```sql
SELECT * FROM students
WHERE name LIKE '%i%';
```

### Q36. Find students whose names have exactly four letters.
```sql
SELECT * FROM students
WHERE name LIKE '____';
```

### Q37. Find students whose names start with 'R'.
```sql
SELECT * FROM students
WHERE name LIKE 'R%';
```

### Q38. Find students whose city ends with "pur".
```sql
SELECT * FROM students
WHERE city LIKE '%pur';
```

### Q39. Find students whose names contain "it".
```sql
SELECT * FROM students
WHERE name LIKE '%it%';
```

### Q40. Find students whose course starts with "B".
```sql
SELECT * FROM students
WHERE course LIKE 'B%';
```

## Part 5: Aggregate Functions

### COUNT()

### Q41. Count all students.
```sql
SELECT COUNT(*) FROM students;
```

### Q42. Count students from Kathmandu.
```sql
SELECT COUNT(*) FROM students
WHERE city = 'Kathmandu';
```

### Q43. Count students studying BCA.
```sql
SELECT COUNT(*) FROM students
WHERE course = 'BCA';
```

### SUM()

### Q44. Find the total marks of all students.
```sql
SELECT SUM(marks) FROM students;
```

### Q45. Find the total marks of BSc CSIT students.
```sql
SELECT SUM(marks) FROM students
WHERE course = 'BSc CSIT';
```

### AVG()

### Q46. Find the average marks.
```sql
SELECT AVG(marks) FROM students;
```

### Q47. Find the average age.
```sql
SELECT AVG(age) FROM students;
```

### Q48. Find the average marks of Kathmandu students.
```sql
SELECT AVG(marks) FROM students
WHERE city = 'Kathmandu';
```

### MAX()

### Q49. Find the highest marks.
```sql
SELECT MAX(marks) FROM students;
```

### Q50. Find the oldest student.
```sql
SELECT * FROM students
ORDER BY age DESC
LIMIT 1;
```

### MIN()

### Q51. Find the lowest marks.
```sql
SELECT MIN(marks) FROM students;
```

### Q52. Find the youngest student.
```sql
SELECT * FROM students
ORDER BY age ASC
LIMIT 1;
```

## Part 6: Bonus Functions

### Q53. Count students in each city.
```sql
SELECT city, COUNT(*) AS total_students
FROM students
GROUP BY city;
```

### Q54. Count students in each course.
```sql
SELECT course, COUNT(*) AS total_students
FROM students
GROUP BY course;
```

### Q55. Find the average marks for each course.
```sql
SELECT course, AVG(marks) AS average_marks
FROM students
GROUP BY course;
```

### Q56. Find the highest marks in each course.
```sql
SELECT course, MAX(marks) AS highest_marks
FROM students
GROUP BY course;
```

### Q57. Find the lowest marks in each city.
```sql
SELECT city, MIN(marks) AS lowest_marks
FROM students
GROUP BY city;
```

### Q58. Find the total marks by city.
```sql
SELECT city, SUM(marks) AS total_marks
FROM students
GROUP BY city;
```

### Q59. Display courses with more than 2 students.
```sql
SELECT course, COUNT(*) AS total_students
FROM students
GROUP BY course
HAVING COUNT(*) > 2;
```

### Q60. Display cities where the average marks are greater than 80.
```sql
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city
HAVING AVG(marks) > 80;
```

## Challenge Project

1. Who is the highest scorer?
```sql
SELECT * FROM students
ORDER BY marks DESC
LIMIT 1;
```

2. Who is the youngest student?
```sql
SELECT * FROM students
ORDER BY age ASC
LIMIT 1;
```

3. How many students are from Kathmandu?
```sql
SELECT COUNT(*) FROM students
WHERE city = 'Kathmandu';
```

4. What is the average age?
```sql
SELECT AVG(age) FROM students;
```

5. List all students whose names start with S.
```sql
SELECT * FROM students
WHERE name LIKE 'S%';
```

6. List students sorted by highest marks.
```sql
SELECT * FROM students
ORDER BY marks DESC;
```

7. Find all BSc CSIT students with marks above 80.
```sql
SELECT * FROM students
WHERE course = 'BSc CSIT' AND marks > 80;
```

8. Find students from Pokhara or Butwal.
```sql
SELECT * FROM students
WHERE city = 'Pokhara' OR city = 'Butwal';
```

9. Count the number of BIT students.
```sql
SELECT COUNT(*) FROM students
WHERE course = 'BIT';
```

10. Find the total marks of all BCA students.
```sql
SELECT SUM(marks) FROM students
WHERE course = 'BCA';
```
