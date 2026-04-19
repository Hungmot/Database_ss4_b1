CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    birth_date DATE,
    email VARCHAR(100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    description VARCHAR(255),
    sessions INT
);

CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE
);

CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(3,1),
    final_score DECIMAL(3,1)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A', '2002-05-10', 'a@student.edu'),
('Tran Thi B', '2001-08-20', 'b@student.edu'),
('Le Van C', '2003-01-15', 'c@student.edu'),
('Pham Thi D', '2002-11-30', 'd@student.edu'),
('Hoang Van E', '2001-03-25', 'e@student.edu');

INSERT INTO Course (course_name, description, sessions) VALUES
('Database Systems', 'Learn SQL', 15),
('Web Development', 'Frontend & Backend', 20),
('Machine Learning', 'Intro to ML', 18),
('Computer Networks', 'Networking basics', 12),
('Operating Systems', 'OS principles', 14);

INSERT INTO Teacher (full_name, email) VALUES
('Nguyen Van X', 'x@teacher.edu'),
('Tran Thi Y', 'y@teacher.edu'),
('Le Van Z', 'z@teacher.edu'),
('Pham Thi M', 'm@teacher.edu'),
('Hoang Van N', 'n@teacher.edu');

INSERT INTO Enrollment (student_id, course_id, enrollment_date) VALUES
(1, 1, '2026-01-10'),
(1, 2, '2026-01-12'),
(2, 1, '2026-01-11'),
(3, 3, '2026-01-15'),
(4, 4, '2026-01-20');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 9.0),
(3, 3, 5.5, 6.5),
(4, 4, 9.0, 9.5);

UPDATE Student SET email = 'new_a@student.edu' WHERE student_id = 1;
UPDATE Course SET description = 'Advanced SQL' WHERE course_id = 1;
UPDATE Result SET final_score = 8.5 WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment WHERE enrollment_id = 5;
DELETE FROM Result WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;
