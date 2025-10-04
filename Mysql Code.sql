-- 1. Enrollment System

-- 1.1 Write SQL to Create a table named student with fields:
-- student(studentId, name, age, department)
CREATE DATABASE enrollment_db;
USE enrollment_db;

CREATE TABLE student (
  studentId INT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  department VARCHAR(100)
);

-- 1.2 Write SQL to Create a table named course with fields:
-- course(courseID, name, credits)
CREATE TABLE course (
  courseID INT PRIMARY KEY,
  name VARCHAR(100),
  credits INT
);

-- 1.3 Write SQL to Create a table named Enrollments with fields:
-- enrollment(eID, sID (Foreign Key referencing Students), 
-- cID (Foreign Key referencing Courses), grade)
CREATE TABLE Enrollments (
  eID INT PRIMARY KEY,
  sID INT,
  cID INT,
  grade VARCHAR(5),
  FOREIGN KEY (sID) REFERENCES student(studentId),
  FOREIGN KEY (cID) REFERENCES course(courseID)
);

-- 1.4 Write SQL query to populate at least 4 rows of dummy data 
-- into each student, course, and enrollment table.

INSERT INTO student (studentId, name, age, department)
VALUES
(1, 'Alice Johnson', 20, 'Computer Science'),
(2, 'Bob Smith', 22, 'Information Technology'),
(3, 'Charlie Brown', 21, 'Software Engineering'),
(4, 'Diana Prince', 23, 'Data Science');

INSERT INTO course (courseID, name, credits)
VALUES
(1, 'Database Systems', 3),
(2, 'Operating Systems', 4),
(3, 'Computer Networks', 3),
(4, 'Software Engineering', 3);


INSERT INTO Enrollments (eID, sID, cID, grade)
VALUES
(1, 1, 1, 'A'),
(2, 2, 2, 'B+'),
(3, 3, 3, 'A-'),
(4, 4, 4, 'B');


INSERT INTO course (courseID, name, credits)
VALUES (5, 'Physics', 4);

-- 1.5 Write SQL query to read all rows/columns from each table.
-- (Take screenshots of each result grid after running these queries.)

SELECT * FROM student;
SELECT * FROM course;
SELECT * FROM Enrollments;


-- Q1: Write SQL to display the names of students and the courses they are enrolled in.
SELECT s.name AS student_name, c.name AS course_name
FROM student s
JOIN Enrollments e ON e.sID = s.studentId
JOIN course c ON c.courseID = e.cID;

-- Q2: Write SQL to display all courses and the students enrolled, including those without any students.
SELECT c.name AS course_name, s.name AS student_name
FROM course c
LEFT JOIN Enrollments e ON e.cID = c.courseID
LEFT JOIN student s ON s.studentId = e.sID;

