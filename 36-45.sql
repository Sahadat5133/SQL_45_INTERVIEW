-- 36. Write an SQL query to fetch nth max GPA from a table.
USE cse;
SELECT DISTINCT GPA FROM student s1
WHERE n-1 = (
   SELECT COUNT(DISTINCT GPA)
   FROM student s2
   WHERE s2.GPA > s1.GPA
);
-- 37. Write an SQL query to fetch MAJOR subjects along 
-- with the max GPA in each of these MAJOR subjects.
USE CSE;
SELECT MAJOR,MAX(GPA) AS MAXGPA FROM student
GROUP BY MAJOR;
-- 38. Write an SQL query to fetch the names of Students who has highest GPA.
USE cse;
SELECT CONCAT(FIRST_NAME," ",LAST_NAME) AS NAME,GPA FROM student
WHERE GPA = (SELECT MAX(GPA) FROM student);
-- 39. Write an SQL query to show the current date and time.
SELECT CURDATE();
SELECT NOW();
-- 40. Write a query to create a new table 
-- which consists of data and structure copied from the other 
-- table (say Student) or clone the table named Student.
CREATE TABLE CLONETABLE AS SELECT * FROM student;

-- 41. Write an SQL query to update the GPA of all the students 
-- in 'Computer Science' MAJOR subject to 7.5.
UPDATE student SET GPA = 7.5
WHERE MAJOR = "Computer Science";

-- 42. Write an SQL query to find the average GPA for each major.
SELECT MAJOR,AVG(GPA) AS AVG_GPA FROM student
group by MAJOR;

-- 43. Write an SQL query to show the top 3 students with the highest GPA.
SELECT * FROM student 
ORDER BY GPA DESC LIMIT 3;
-- 44. Write an SQL query to find the number of 
-- students in each major who have a GPA greater than 7.5.
SELECT MAJOR, COUNT(STUDENT_ID) AS HIGH_GPA_COUNT
FROM Student
WHERE GPA > 7.5
GROUP BY MAJOR;

-- 45. Write an SQL query to find the 
-- students who have the same GPA as 'Shivansh Mahajan
SELECT * FROM student
WHERE GPA = (SELECT GPA FROM student WHERE STUDENT_ID = 201);