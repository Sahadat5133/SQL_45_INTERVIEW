-- 26. Write an SQL query to show one row twice in results from a table.
USE CSE;
SELECT * FROM student
UNION ALL 
SELECT * FROM student
ORDER BY STUDENT_ID;
-- 27. Write an SQL query to list STUDENT_ID who does not get Scholarship.
SELECT STUDENT_ID FROM student
WHERE STUDENT_ID NOT IN (SELECT STUDENT_REF_ID FROM scholarships);

-- 28. Write an SQL query to fetch the first 50% records from a table.
SELECT * FROM student
LIMIT 4;
-- 29. Write an SQL query to fetch the MAJOR 
-- subject that have less than 4 people in it.
SELECT MAJOR,COUNT(MAJOR) FROM student
GROUP BY MAJOR 
HAVING COUNT(MAJOR) < 4;

-- 30. Write an SQL query to show all MAJOR subject along 
-- with the number of people in there.
SELECT MAJOR,COUNT(MAJOR) FROM student
GROUP BY MAJOR;

-- 31. Write an SQL query to show the last record from a table.
SELECT * FROM student
ORDER BY STUDENT_ID DESC LIMIT 1;

-- 32. Write an SQL query to fetch the first row of a table.
SELECT * FROM student
LIMIT 1;

-- 33. Write an SQL query to fetch the last five records from a table.
SELECT * FROM student
ORDER BY STUDENT_ID DESC LIMIT 5;
-- 34. Write an SQL query to fetch three max 
-- GPA from a table using co-related subquery.
SELECT DISTINCT GPA
FROM student s1
WHERE 2 >= (
    SELECT COUNT(DISTINCT GPA)
    FROM student s2
    WHERE s2.GPA > s1.GPA
);
-- 34. Write an SQL query to fetch three min
-- GPA from a table using co-related subquery.
SELECT DISTINCT GPA
FROM student s1
WHERE 2 >= (
    SELECT COUNT(DISTINCT GPA)
    FROM student s2
    WHERE s2.GPA < s1.GPA
);

