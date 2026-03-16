-- 1. Write a SQL query to fetch "FIRST_NAME" from the 
-- Student table in upper case and use ALIAS name as STUDENT_NAME.
 SELECT FIRST_NAME AS STUDENT_NAME FROM student;
 -- 2. Write a SQL query to fetch unique values 
--  of MAJOR Subjects from Student table.
SELECT distinct(MAJOR) AS MAJOR_SUBJECT FROM student;
-- 3. Write a SQL query to print the first 3 characters 
-- of FIRST_NAME from Student table.
SELECT substring(FIRST_NAME,1,3) FROM student;
-- 4. Write a SQL query to find the position of 
-- alphabet ('a') int the first name column 'Shivansh' from Student table.

SELECT instr(LOWER(FIRST_NAME),'a') FROM student
WHERE FIRST_NAME = 'Shivansh';

-- 5. Write a SQL query that fetches the unique values of MAJOR Subjects 
-- from Student table and print its length.
SELECT distinct(MAJOR),(length(MAJOR)) AS LENTH_MAJOR from student;

-- 6. Write a SQL query to print FIRST_NAME from 
-- the Student table after replacing 'a' with 'A'.
SELECT REPLACE(FIRST_NAME,'a','A') FROM student;
-- 7. Write a SQL query to print the FIRST_NAME and LAST_NAME from 
-- Student table into single column COMPLETE_NAME.
SELECT concat(FIRST_NAME,' ',LAST_NAME) AS COMPLETE_NAME FROM student;
-- 8. Write a SQL query to print all Student details from Student 
-- table order by FIRST_NAME Ascending and MAJOR Subject descending .
SELECT * FROM student
ORDER BY FIRST_NAME ASC,MAJOR DESC;
-- 9. Write a SQL query to print details of the Students with the FIRST_NAME 
-- as 'Prem' and 'Shivansh' from Student table.
SELECT * FROM student
WHERE FIRST_NAME IN('Prem','Shivansh');
-- 10. Write a SQL query to print details of the Students excluding FIRST_NAME 
-- as 'Prem' and 'Shivansh' from Student table.
SELECT * FROM student
WHERE FIRST_NAME NOT IN('Prem','Shivansh');
-- 11. Write a SQL query to print details of 
-- the Students whose FIRST_NAME ends with 'a'.
SELECT * FROM student
WHERE FIRST_NAME LIKE '%a';
-- 12. Write an SQL query to print details of the Students whose FIRST_NAME 
-- ends with ‘a’ and contains five alphabets.
SELECT * FROM student
WHERE FIRST_NAME LIKE '____a';
-- 13. Write an SQL query to print details of the 
-- Students whose GPA lies between 9.00 and 9.99.
SELECT * FROM student
WHERE GPA BETWEEN 9.00 AND 9.99;
-- 14. Write an SQL query to fetch the count of Students 
-- having Major Subject ‘Computer Science’.
SELECT MAJOR,COUNT(*) FROM student
WHERE MAJOR = 'Computer Science';
-- 15. Write an SQL query to fetch Students 
-- full names with GPA >= 8.5 and <= 9.5.
SELECT CONCAT(FIRST_NAME,' ',LAST_NAME) FROM student
WHERE GPA BETWEEN 8.5 AND 9.5;

-- 16. Write an SQL query to fetch the no. of Students 
-- for each MAJOR subject in the descending order.
SELECT MAJOR, COUNT(MAJOR) from student 
group by MAJOR order by COUNT(MAJOR) DESC;

-- 17. Display the details of students who have received scholarships, 
-- including their names, scholarship amounts, and scholarship dates.

USE cse;
SELECT 
     student.FIRST_NAME,
     student.LAST_NAME,
     scholarships.SCHOLARSHIP_AMOUNT,
     scholarships.SCHOLARSHIP_DATE
FROM student
INNER JOIN
  scholarships ON student.STUDENT_ID = scholarships.STUDENT_REF_ID;
-- 18. Write an SQL query to show only odd rows from Student table.
SELECT * FROM cse.student
WHERE STUDENT_ID % 2 != 0;
-- 18. Write an SQL query to show only even rows from Student table.
SELECT * FROM cse.student
WHERE STUDENT_ID % 2 = 0;

-- 21. Write an SQL query to show the top n (say 5) 
-- records of Student table order by descending GPA.
SELECT * FROM cse.student
ORDER BY GPA DESC LIMIT 5;

-- 22. Write an SQL query to determine the nth 
-- (say n=5) highest GPA from a table.
SELECT * FROM cse.student
order by GPA DESC LIMIT 4,1;
-- 23. Write an SQL query to determine the 
-- 5th highest GPA without using LIMIT keyword.
SELECT DISTINCT GPA
FROM cse.student s1
WHERE 4 = (
    SELECT COUNT(DISTINCT GPA)
    FROM cse.student s2
    WHERE s2.GPA > s1.GPA
);

-- 24. Write an SQL query to fetch the list of Students with the same GPA.
USE cse;
SELECT * FROM student s1,student s2
WHERE s1.GPA = s2.GPA AND s1.STUDENT_ID != s2.STUDENT_ID;

-- 25. Write an SQL query to show the second highest 
-- GPA from a Student table using sub-query.
USE cse;
SELECT DISTINCT GPA
FROM student s1
WHERE 1 = (
    SELECT COUNT(DISTINCT GPA)
    FROM student s2
    WHERE s2.GPA > s1.GPA
);