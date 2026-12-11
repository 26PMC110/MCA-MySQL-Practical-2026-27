/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation
Purpose      : Querying Data 
Author       : Alen Jacob
Date         : 04-12-2026
--------------------------------------------------
*/

SQL Concepts used:
1. SELECT
2. WHERE
3. AND / OR
4. LIKE
5. ORDER BY
6. DESC
7. COUNT()
8. AVG()
9. GROUP BY
10. INNER JOIN
--------------------------------------------------
*/
USE college_db;


-- Exercise 8: Basic filtering with AND/OR
-- Find students older than 20 belonging to department_id 1
SELECT *
FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Pattern matching with LIKE
-- Find students whose email ends with @gmail.com

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting results
-- List all students by admission_date in descending order
SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise 11: Aggregation (COUNT, AVG)
-- Find the total number of students
SELECT COUNT(*) AS total_students
FROM student;

-- Find the average age of all students

SELECT AVG(age) AS average_age
FROM student;


-- Exercise 12: Grouping data (GROUP BY)
-- Find the number of students in each department

SELECT
    department_id,
    COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- Exercise 13: Joining tables (INNER JOIN)
-- Display student name, email, and department name
SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;
