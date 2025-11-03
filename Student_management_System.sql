CREATE DATABASE student_management;
USE student_management;

-- Students table
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50),
    date_of_birth DATE
);

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50)
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    credits INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    semester VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT,
    marks_obtained INT CHECK (marks_obtained BETWEEN 0 AND 100),
    grade CHAR(2),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO students (name, email, department, date_of_birth) VALUES
('Amit Yadav', 'amit@example.com', 'Computer Science', '2003-05-12'),
('Riya Sharma', 'riya@example.com', 'Electronics', '2002-11-23'),
('Vikram Singh', 'vikram@example.com', 'Mechanical', '2003-01-15'),
('Priya Verma', 'priya@example.com', 'Computer Science', '2003-02-20'),
('Karan Patel', 'karan@example.com', 'Civil', '2002-08-05');

INSERT INTO teachers (name, email, department) VALUES
('Dr. Neha Verma', 'neha@college.edu', 'Computer Science'),
('Prof. Rahul Mehta', 'rahul@college.edu', 'Electronics'),
('Dr. Anjali Das', 'anjali@college.edu', 'Mechanical');

INSERT INTO courses (course_name, credits, teacher_id) VALUES
('Database Systems', 4, 1),
('Digital Circuits', 3, 2),
('Operating Systems', 4, 1),
('Thermodynamics', 3, 3),
('Structural Analysis', 3, 3);

INSERT INTO enrollments (student_id, course_id, semester) VALUES
(1, 1, 'Sem5'),
(1, 3, 'Sem5'),
(2, 2, 'Sem5'),
(3, 4, 'Sem5'),
(4, 1, 'Sem5'),
(5, 5, 'Sem5');
INSERT INTO marks (enrollment_id, marks_obtained, grade) VALUES
(1, 85, 'A'),
(2, 90, 'A'),
(3, 78, 'B'),
(4, 70, 'C'),
(5, 88, 'A'),
(6, 65, 'C');

SELECT * FROM students;
SELECT * FROM teachers;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM marks;

SELECT 
    s.name AS student_name,
    c.course_name,
    e.semester
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT DISTINCT 
    s.name AS student_name,
    t.name AS teacher_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN teachers t ON c.teacher_id = t.teacher_id
WHERE t.name = 'Dr. Neha Verma';

CREATE VIEW student_performance AS
SELECT 
    s.name AS student_name,
    c.course_name,
    m.marks_obtained,
    m.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN marks m ON e.enrollment_id = m.enrollment_id;

SELECT * FROM student_performance;
