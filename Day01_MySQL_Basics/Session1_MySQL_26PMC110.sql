
/*
--------------------------------------------------
Course  : MCA - MySQL Practical
Session : 1
Topic   : Library Database Creation
Author  : Alen 
Date      : 02-12-2026

--------------------------------------------------
*/

-- 1. Create database
CREATE DATABASE library_db;

-- Select database
USE library_db;


-- 2. Create BOOK table
CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(50) NOT NULL,

    isbn VARCHAR(20) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);


-- 3. Create MEMBER table
CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(50) NOT NULL,

    email VARCHAR(25) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);


-- 4. Display all tables
SHOW TABLES;


-- 5. Display BOOK table structure
DESCRIBE book;


-- 6. Display MEMBER table structure
DESCRIBE member;
