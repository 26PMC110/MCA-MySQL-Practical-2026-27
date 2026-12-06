/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 1 Scenario
Topic        : Database Creation
Purpose      : Database Design and Implementation from a Scenario
Author       : Alen Jacob
Date         : 06-12-2026
--------------------------------------------------
*/

# Step 1: Database Creation

CREATE DATABASE citycare_db;
USE citycare_db;


# Step 2 & 3: Table Creation

-- Department table
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

-- Doctor table
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(50) NOT NULL UNIQUE,
    doctor_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Patient table
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- Appointment table
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);


# Step 4: Verify Table Structure

SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


# Step 5: Insert Sample Records

-- Insert departments
INSERT INTO department (department_name, floor_number)
VALUES
('Orthopedics', 4),
('General Medicine', 1);

-- Insert doctors
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('CC201', 'Dr. Nikhil Raj', 'Orthopedic Surgeon',
 'nikhil.raj@gmail.com', 1),
('CC202', 'Dr. Sarah Mathew', 'General Physician',
 'sarah.mathew@gmail.com', 2);

-- Insert patients
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Adithya Krishnan', '2001-03-12', '9123456780', 'B+'),
('Neha Varghese', '1999-11-25', '9123456781', 'AB-');

-- Insert appointments
INSERT INTO appointment
(appointment_date, appointment_time, doctor_id, patient_id)
VALUES
('2026-12-15', '09:30:00', 1, 1),
('2026-12-16', '14:00:00', 2, 2);


# Step 6: Test Constraints

-- 1. Test FOREIGN KEY constraint
-- Expected error: Department ID 999 does not exist.

INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('CC203', 'Dr. Vivek Kumar', 'Neurologist',
 'vivek.kumar@gmail.com', 999);


-- 2. Test CHECK constraint
-- Expected error: C+ is not a valid blood group.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Arjun Das', '2000-07-18', '9123456782', 'C+');


-- 3. Test UNIQUE constraint
-- First record should be inserted successfully.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Riya Mohan', '2002-01-14', '9988776655', 'O+');

-- Expected error: The same phone number cannot be inserted again.

INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Joel Thomas', '2001-09-22', '9988776655', 'A-');


-- 4. Test NOT NULL constraint
-- Expected error: Doctor name cannot be NULL.

INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('CC204', 'Dermatologist', 'dermatologist@gmail.com', 1);