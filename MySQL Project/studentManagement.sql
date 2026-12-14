

CREATE DATABASE IF NOT EXISTS student_management;

USE student_management;



CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT,
    major VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    credits INT NOT NULL
);

CREATE TABLE IF NOT EXISTS enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    UNIQUE (student_id, course_id)
);



INSERT INTO students (name, email, age, major)
VALUES
('Ahmed Ali', 'ahmed@gmail.com', 22, 'Information Technology'),
('Mohammed Saif', 'mohammed@gmail.com', 23, 'Information Technology'),
('Ali Hassan', 'ali@gmail.com', 21, 'Computer Science'),
('Omar Khaled', 'omar@gmail.com', 24, 'Software Engineering');

INSERT INTO courses (course_name, course_code, credits)
VALUES
('Database Systems', 'IT101', 3),
('Web Development', 'IT102', 4),
('Programming', 'IT103', 3);

INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-12-01'),
(1, 2, '2026-12-02'),
(2, 1, '2026-12-03'),
(3, 3, '2026-12-04'),
(4, 2, '2026-12-05');



SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrollments;



UPDATE students
SET age = 24
WHERE id = 1;

SELECT * FROM students WHERE id = 1;



DELETE FROM enrollments
WHERE id = 5;

SELECT * FROM enrollments;



SELECT
    students.name AS student_name,
    courses.course_name,
    enrollments.enrollment_date
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN courses ON enrollments.course_id = courses.id;



SELECT COUNT(*) AS total_students
FROM students;



SELECT *
FROM students
WHERE major = 'Information Technology';



SELECT *
FROM students
ORDER BY age DESC;



ALTER TABLE students
ADD phone VARCHAR(20);

DESCRIBE students;



SHOW TABLES;

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;




DELETE FROM enrollments
WHERE id = 5;



ALTER TABLE students
ADD phone VARCHAR(20);

SELECT *
FROM students
WHERE major = 'Information Technology';









USE student_management;

-- Check database
SELECT DATABASE();

-- Check tables
SHOW TABLES;

-- Count students
SELECT COUNT(*) AS total_students
FROM students;

-- Count courses
SELECT COUNT(*) AS total_courses
FROM courses;

-- Count enrollments
SELECT COUNT(*) AS total_enrollments
FROM enrollments;

-- Check students
SELECT * FROM students;

-- Check courses
SELECT * FROM courses;

-- Check enrollments
SELECT * FROM enrollments;

-- Check relationships
SELECT
    s.name,
    c.course_name
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id;