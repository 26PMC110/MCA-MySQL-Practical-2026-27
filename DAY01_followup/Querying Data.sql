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

USE college_db;

SELECT * FROM student
WHERE age > 20 AND department_id = 1;


SELECT * FROM student
WHERE email LIKE '%@gmail.com';



SELECT * FROM student
ORDER BY admission_date DESC;


SELECT COUNT(*) AS total_students
FROM student;



SELECT ROUND(AVG(age)) AS average_age
FROM student;


SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;


SELECT student.student_name,
       student.email,
       department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;