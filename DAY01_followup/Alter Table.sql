/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Database Creation
Purpose      : Altering Table Structure 
Author       : Alen Jacob
Date         : 04-12-2026
--------------------------------------------------
*/

SQL Concepts used:
1. ALTER TABLE
2. ADD COLUMN
3. MODIFY COLUMN
4. DROP COLUMN
--------------------------------------------------
*/

USE college_db;


-- Exercise 5: Add a new column
-- Add phone_number column to the student table
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);
-- View the updated student table structure
DESCRIBE student;


-- Exercise 6: Modify a column
-- Change student_name from VARCHAR(60) to VARCHAR(100)
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);
-- View the updated student table structure
DESCRIBE student;

-- Exercise 7: Drop a column
-- Remove the building column from the department table
ALTER TABLE department
DROP COLUMN building;

-- View the updated department table structure
DESCRIBE department;
/*
