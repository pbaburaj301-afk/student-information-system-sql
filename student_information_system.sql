-- STUDENT INFORMATION SYSTEM SQL PROJECT

-- 1. Create Database
CREATE DATABASE StudentInfoSystem;
USE StudentInfoSystem;

-- 2. Create Tables

-- Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE
);

-- Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    credits INT
);

-- Enrollment Table (Many-to-Many)
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Grades Table
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    grade CHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);

-- 3. Insert Sample Data

INSERT INTO Students (first_name, last_name, dob, gender, email) VALUES
('John', 'Doe', '2002-05-10', 'Male', 'john.doe@email.com'),
('Emma', 'Smith', '2001-11-22', 'Female', 'emma.smith@email.com'),
('Liam', 'Johnson', '2003-01-15', 'Male', 'liam.johnson@email.com');

INSERT INTO Courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Computer Networks', 3),
('Data Structures', 4);

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-06-01'),
(1, 2, '2024-06-02'),
(2, 3, '2024-06-03');

INSERT INTO Grades (enrollment_id, grade) VALUES
(1, 'A'),
(2, 'B'),
(3, 'A');

-- 4. Queries

-- List all students with their courses
SELECT s.first_name, s.last_name, c.course_name
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- Find students with grade 'A'
SELECT s.first_name, s.last_name, g.grade
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE g.grade = 'A';

-- Count students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id;

-- 5. Create a View
CREATE VIEW StudentGradesView AS
SELECT s.student_id, s.first_name, s.last_name, c.course_name, g.grade
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = e.course_id
JOIN Grades g ON e.enrollment_id = g.enrollment_id;

-- 6. Stored Procedure: Get student report
DELIMITER //
CREATE PROCEDURE GetStudentReport(IN sid INT)
BEGIN
    SELECT s.first_name, s.last_name, c.course_name, g.grade
    FROM Students s
    JOIN Enrollment e ON s.student_id = e.student_id
    JOIN Courses c ON e.course_id = c.course_id
    JOIN Grades g ON e.enrollment_id = g.enrollment_id
    WHERE s.student_id = sid;
END //
DELIMITER ;
