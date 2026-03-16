CREATE DATABASE CSE;
USE CSE;

CREATE TABLE Students(
StudentID INT,
Name VARCHAR(50),
Department VARCHAR(20),
CGPA FLOAT,
City VARCHAR(20)
);
INSERT INTO Students VALUES
(101,'Rahim','CSE',3.80,'Dhaka'),
(102,'Karim','CSE',3.50,'Chittagong'),
(103,'Ayesha','EEE',3.90,'Dhaka'),
(104,'Tanvir','CSE',3.20,'Khulna'),
(105,'Sumaiya','BBA',3.70,'Dhaka');

CREATE TABLE Courses(
CourseID VARCHAR(10),
CourseName VARCHAR(50),
Credit INT
);

INSERT INTO Courses VALUES
('C101','Database',3),
('C102','Operating System',3),
('C103','Data Structure',3),
('C104','Software Engineering',3);

CREATE TABLE Results(
ResultID INT,
StudentID INT,
CourseID VARCHAR(10),
Grade CHAR(2)
);

INSERT INTO Results VALUES
(1,101,'C101','A'),
(2,101,'C103','B'),
(3,102,'C101','B'),
(4,103,'C102','A'),
(5,104,'C103','C');