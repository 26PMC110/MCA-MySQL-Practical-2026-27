/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation
Purpose      : follow-up college_db
Author       : Alen Jacob
Date         : 04-12-2026
--------------------------------------------------
*/

SQL Concepts used:
1. INSERT INTO
2. VALUES
3. Multiple Row Insertion
--------------------------------------------------
*/

USE college_db;

-- 1. Insert additional departments
INSERT INTO department
(department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

-- View department records
SELECT * FROM department;

-- 2. Insert additional students
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera.joseph@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- View student records
SELECT * FROM student;

-- 3. Insert courses
INSERT INTO course
(course_name, course_code, course_duration, course_fee, course_status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- View course records
SELECT * FROM course;
/*
