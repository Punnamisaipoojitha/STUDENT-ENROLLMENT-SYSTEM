CREATE DATABASE StudentEnrollmentSystem;
USE StudentEnrollmentSystem;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Age INT,
    Department VARCHAR(50)
);
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade CHAR(2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students VALUES
(1,'Ravi',20,'CSE'),
(2,'Anita',21,'ECE'),
(3,'Rahul',22,'EEE'),
(4,'Sneha',20,'CSE');

INSERT INTO Courses VALUES
(101,'DBMS',4),
(102,'Operating Systems',3),
(103,'Computer Networks',3),
(104,'Data Structures',4);

INSERT INTO Enrollments VALUES
(1,1,101,'A'),
(2,2,102,'B'),
(3,3,103,'A'),
(4,4,101,'B'),
(5,1,104,'A');

SELECT * FROM Students;

SELECT * FROM Courses;

SELECT * FROM Enrollments;

SELECT Students.StudentName
FROM Students
JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
JOIN Courses ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName = 'DBMS';

SELECT Students.StudentName, Courses.CourseName, Enrollments.Grade
FROM Students
JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
JOIN Courses ON Enrollments.CourseID = Courses.CourseID;
SELECT AVG(Age) AS Average_Age FROM Students;