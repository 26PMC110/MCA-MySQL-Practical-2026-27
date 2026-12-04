USE college_db;
 
SELECT * FROM department;

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 2);
SELECT * FROM student;