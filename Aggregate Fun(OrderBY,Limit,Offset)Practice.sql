show databases;
use collegedb;

INSERT INTO stud VALUES
(1,'Shravani',85,20,'Mumbai'),
(2,'Sejal',78,21,'Pune'),
(3,'Yash',92,22,'Mumbai'),
(4,'Takshak',65,23,'Delhi'),
(5,'Jidnyasa',78,20,'Nagpur'),
(6,'Paras',86,22,'Delhi');
INSERT INTO stud VALUES (7,'Manasi',85,23,'Pune');
INSERT INTO stud VALUES (8,'Rahul',60,19,'Pune');

SELECT * FROM stud;

# ****** Part 1 *********
# 1. Count how many students scored less than 60 marks.
SELECT COUNT(*) FROM stud
WHERE marks < 70;

# 2. Find the average marks of students who are older than 21.
SELECT AVG(marks) FROM stud
WHERE age > 21;

# 3. Display students who scored exactly equal to the maximum marks.
SELECT * FROM stud
WHERE marks = (SELECT MAX(marks)FROM stud);

# 4. Count how many students belongs to Delhi.
SELECT COUNT(*) FROM stud
WHERE city = 'Delhi';

# 5. Find the minimum marks scored by any student from mumbai.
SELECT MIN(marks) FROM stud
WHERE city = 'Mumbai';

# 6. Display students who scored below the avg marks.
SELECT * FROM stud
WHERE marks < (SELECT AVG(marks) FROM stud);

# 7. Display students whose marks are greater than the minimum marks.
SELECT * FROM stud
WHERE marks > (SELECT MIN(marks) FROM stud);

# 8. count how many students scored above the class average.
SELECT COUNT(*) FROM stud
WHERE marks > (SELECT AVG(marks) FROM stud);

# 9. Display students whose marks are between 70 and 90.
SELECT * FROM stud
WHERE marks BETWEEN 70 AND 90;

# 10. Find the average marks of students from pune.
SELECT AVG(marks) FROM stud
WHERE city = 'Pune';

# 11. Display the highest scoring student
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 1;

# 12. Display the second highest scoring student
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 1 OFFSET 1;

# 13. Display the third highest scoring student
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 1 OFFSET 2;

# 14. Display the second lowest marks.
SELECT * FROM stud
ORDER BY marks ASC
LIMIT 1 OFFSET 1;

# 15. Display the top 3 lowest scoring student.
SELECT * FROM stud
ORDER BY marks ASC
LIMIT 3;

# 16. Display students who scored more than average, sorted by marks descending
SELECT * FROM stud
WHERE marks > (SELECT AVG(marks) FROM stud)
ORDER BY marks DESC;

# 17. Display the top 5 student, skipping the first 1
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 5 OFFSET 1;

# 18. Dipslay the student ranked 3rd TO 5th based on marks
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 3 OFFSET 2;

# 19. Display the lowest scorer, ignoring the absolute lowest.
SELECT * FROM stud
ORDER BY marks ASC
LIMIT 1 OFFSET 1;

# 20. Display students who scored above 70, sorted by marks, showing only first 3.
SELECT * FROM stud
WHERE marks > 70
ORDER BY marks DESC
LIMIT 3;

# 21. Display the students whose marks are equal to the average marks.
SELECT * FROM stud
WHERE marks = (SELECT AVG(marks) FROM stud);

# 22. Find the difference between maximum and minimumm marks
SELECT max(marks) - min(marks) AS difference FROM stud;

# 23. Count studetns who scored within 10 marks of the topper.
SELECT COUNT(*)FROM stud
WHERE marks > (SELECT MAX(marks - 10) FROM stud);

# 24. Display students who scored more than the avg but less than the max.
SELECT * FROM stud
WHERE marks > (SELECT AVG(marks)from stud) AND 
marks < (select max(marks) FROM stud);

# 25. Display stud who are not the topper, but scored in top 3.
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 1 OFFSET 1; 

# Group BY
SELECT city, sum(marks) 
from stud
group by city
HAVING sum(marks) >= 78;
