-- 1. Display all records from Students table.
SELECT * FROM students;
-- 2. Show only Name and CGPA.
SELECT Name,CGPA FROM students;
-- 3. Show students whose Department is CSE.
SELECT * FROM students
WHERE Department = "CSE";
-- 4. Show students whose CGPA is greater than 3.5.
SELECT * FROM students
WHERE CGPA > 3.5;
-- 5. Show students from Dhaka city.
SELECT * FROM students
WHERE City = "Dhaka";
-- Aggregate Function
-- 6. Find average CGPA.
SELECT avg(CGPA) FROM students;
-- 7. Find maximum CGPA.
SELECT MAX(CGPA) FROM students;
-- 8. Find minimum CGPA.
SELECT MIN(CGPA) FROM students;
-- 9.Count total students.
SELECT COUNT(*) FROM students;
-- 10. Count students in CSE department.
SELECT COUNT(*) FROM students
WHERE Department = "CSE";

-- ORDER BY

-- 11. Show students ordered by CGPA (highest first)

SELECT * FROM students
ORDER BY CGPA DESC;
-- 12. Show students ordered by Name.
SELECT * FROM students
ORDER BY Name;