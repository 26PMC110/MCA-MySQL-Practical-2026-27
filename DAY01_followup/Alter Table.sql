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

USE college_db;

ALTER TABLE student
ADD phone_number VARCHAR(15);

DESC student;


ALTER TABLE student
MODIFY student_name VARCHAR(100);

DESC student;


ALTER TABLE department
DROP COLUMN building;

DESC department;