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

-- Exercise 1: Update a single record
-- Update Arun Kumar's department to Commerce (department_id = 2)
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

-- View the updated student record
SELECT * FROM student
WHERE student_name = 'Arun Kumar';


-- Exercise 2: Update multiple records
-- Increase the fee of all courses by 10%
UPDATE course
SET course_fee = course_fee * 1.10;

-- View updated course records
SELECT * FROM course;


-- Exercise 3: Delete a record
-- Delete Amit Singh's student record
DELETE FROM student
WHERE student_name = 'Amit Singh';

-- Verify the deletion
SELECT * FROM student
WHERE student_name = 'Amit Singh';


-- Exercise 4: Safe delete practice
-- Try deleting the Science department (department_id = 3)
DELETE FROM department
WHERE department_id = 3;

-- Result:MySQL Error (1451): Cannot delete or update a parent row: a foreign key constraint fails (`college_db`.`student`, CONSTRAINT `student_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`))

-- View department records
SELECT * FROM department;

-- View students belonging to Science
SELECT * FROM student
WHERE department_id = 3;
/*
