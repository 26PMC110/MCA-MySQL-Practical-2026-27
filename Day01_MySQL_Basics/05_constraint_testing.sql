
/*
--------------------------------------------------
Course    : MySQL Practical
Session   : Day 01 - MySQL Basics
Topic     : Constraint Testing
Purpose   : Testing different SQL constraints
Author    : Alen Jacob
Date      : 02-12-2026
--------------------------------------------------
*/

USE college_db;

-- 1. Insert valid department records
INSERT INTO department (department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Computer Science', 'Block B'),
('Commerce', DEFAULT);

-- Display department records
SELECT * FROM department;


-- 2. Insert valid student records
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Alen Jacob', 'alen@gmail.com', 21, '2026-06-01', 1),
('Ashish Benoy', 'ashish@gmail.com', 22, '2026-06-02', 2),
('John Mathew', 'john@gmail.com', 23, '2026-06-03', 3);

-- Display student records
SELECT * FROM student;


-- 3. Test DEFAULT constraint
INSERT INTO department (department_name)
VALUES ('Mathematics');

SELECT * FROM department;


-- 4. Test UNIQUE constraint
-- Duplicate department name (should produce an error)
-- INSERT INTO department (department_name)
-- VALUES ('Commerce');


-- 5. Test PRIMARY KEY constraint
-- Duplicate primary key (should produce an error)
-- INSERT INTO department
-- (department_id, department_name)
-- VALUES (1, 'Physics');


-- 6. Test NOT NULL constraint
-- Missing student name (should produce an error)
-- INSERT INTO student
-- (email, age, admission_date, department_id)
-- VALUES ('test@gmail.com', 20, '2026-06-05', 1);


-- 7. Test CHECK constraint
-- Age below 18 (should produce an error)
-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES ('Test Student', 'test1@gmail.com', 16, '2026-06-05', 1);


-- 8. Test FOREIGN KEY constraint
-- Department ID 99 does not exist (should produce an error)
-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES ('Test User', 'test2@gmail.com', 20, '2026-06-05', 99);


-- 9. Display final records
SELECT * FROM department;
SELECT * FROM student;
