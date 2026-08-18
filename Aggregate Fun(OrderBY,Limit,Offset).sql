show databases;
use collegedb;

CREATE TABLE IF NOT EXISTS stud(id INT, s_name VARCHAR(50), marks FLOAT, age INT, city VARCHAR(50));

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

# ********* AGGEREGATE FUNCTION ***********
#Total Number of students
SELECT COUNT(*) AS total_students FROM stud;

#Average Marks using max function
SELECT MAX(marks) FROM stud;

SELECT MIN(marks) FROM stud;

SELECT COUNT(*)FROM stud WHERE city = 'Pune';

SELECT AVG(marks) FROM stud;

SELECT SUM(marks) FROM stud; 

# ***** ORDER BY ********
SELECT * FROM stud
ORDER BY marks DESC;

SELECT * FROM stud
ORDER BY s_name ASC;

# ******* LIMIT ***********
# 1. Top 3 records WILL RETURN
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 3;

# 2. First 2 record
SELECT * FROM stud
LIMIT 2;

# 3.Show top 2 students from pune_____?
SELECT * FROM stud
WHERE city = 'Pune'
ORDER BY marks DESC
LIMIT 2;

# ******* OFFSET *******
# 1. SKIP 2 rows
SELECT * FROM stud
ORDER BY id
LIMIT 4 OFFSET 2;

# 2. 3RD AND 6TH RECORD SKIP it will not possible 
SELECT * FROM stud
WHERE id = 1 or id = 2 or id = 4 or id = 6 # it will work manualy
ORDER BY id
limit 6 offset 3;

# 3. 3rd and 6th record skip manualy one by one
SELECT * FROM stud
ORDER BY id
LIMIT 4 OFFSET 2;

SELECT * FROM stud
WHERE id NOT IN(3,6);

# Execution order
SELECT * FROM stud
ORDER BY marks ASC, city DESC;

# ************* Assignment Aggregate Function ***********

# 1. Count totla number of student.
SELECT COUNT(*) FROM stud;

# 2. Find the average marks of all students.
SELECT AVG(marks) FROM stud;

# 3. Display the higest marks obtained.
SELECT MAX(marks) FROM stud;

# 4. Display the lowest marks obtained.
SELECT MIN(marks) FROM stud;

# 5. Count how many students belongs to Mumbai.
SELECT COUNT(city) FROM stud
WHERE city = 'Mumbai';
 
# 6. Find the average marks of students from Pune.
SELECT AVG(marks) FROM stud
WHERE city = 'Pune';

# ************* Assignment ORDER BY ***********

# 7. Display all student records sorted by marks(highest first).
SELECT * FROM stud
ORDER BY marks DESC;

# 8. Display students sorted by name in ascending order.
SELECT * FROM stud
ORDER BY s_name ASC;

# 9. Display students sorted by city, and within each city sort by marks descending.
SELECT * FROM stud
ORDER BY marks DESC, city ASC;

# 10. Display the top 3 highest scoring student.
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 3;

# 11. Display teh lowest 2 scoring student
SELECT * FROM stud
ORDER BY marks ASC
LIMIT 2;

# ************* Assignment LIMIT OFFSET ***********

# 12. Display the first 3 students based on student id
SELECT * FROM stud
ORDER BY id
limit 3;

# 13. Skip the first 2 student and display the next 3 student
SELECT * FROM stud
limit 5 offset 2;

# 14. Display the 2nd and 3rd highest scoring student
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 2 OFFSET 1;

# 15. Skip the topper and display the next 2 student
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 2 OFFSET 1;

# ************* Assignment Combined ***********

# 16. Display the top 5 students, skipping the first 2.
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 5 OFFSET 2;

# 17. Display the 3rd highest marks using LIMIT AND OFFSET.
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 1 OFFSET 2;

# 18. Display student sorted by age(youngest first) and show only first 4 records.
SELECT * FROM stud
ORDER BY age ASC
LIMIT 4;

# 19. Display the top 2 students from the entire table ignoring the highest scorer.
SELECT * FROM stud
ORDER BY marks DESC
LIMIT 2 OFFSET 1;

# ************* MISCELLANEOUS ***********
# 1. Count how many students scored more than 75 marks
SELECT COUNT(marks) FROM stud
WHERE marks > 75;

# 2. Display students who scored above average marks.
SELECT * FROM stud
WHERE marks > (SELECT AVG(marks) FROM stud);

# 3. Display the second lowest marks
SELECT * FROM stud
ORDER BY marks ASC
LIMIT 1 OFFSET 1;