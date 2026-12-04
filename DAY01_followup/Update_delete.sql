/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation
Purpose      : follow-up college_db Update_Delete
Author       : Alen Jacob
Date         : 04-12-2026
--------------------------------------------------
*/

USE college_db;

UPDATE student
SET department_id = 2
WHERE student_id = 1;

SELECT * FROM student
WHERE student_id = 1;

UPDATE course
SET course_fee = course_fee * 1.10
WHERE course_id > 0;

SELECT * FROM course;


DELETE FROM student
WHERE email = 'amit@gmail.com';

SELECT * FROM student;


DELETE FROM department
WHERE department_id = 9;

