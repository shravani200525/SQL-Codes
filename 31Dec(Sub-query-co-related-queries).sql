SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS subquery;
USE subquery;
show tables;
CREATE TABLE IF NOT EXISTS Students(s_id INT, s_name VARCHAR(50), marks INT, class_id INT);
INSERT INTO Students VALUES
(1,'Asha',80,101),
(2,'Ravi',60,101),
(3,'Neha',75,102),
(4,'Aman',40,102),
(5,'Kiran',90,103);
SELECT * FROM Students;

CREATE TABLE IF NOT EXISTS Courses(class_id INT,class_name varchar(50));
INSERT INTO Courses VALUES (101,'Maths'),(102,'Science'),(103,'English');
SELECT * FROM Courses;

### 1.SHOW Students who Scored More than average marks.
SELECT * from Students
where marks > 
(select AVG(marks) FROM Students);

## SUBQUERY USING IN 

## 2. Show Students Who are in Science or English Class
SELECT s_name 
from Students
where class_id IN(
select class_id 
from Courses
WHERE class_name in ('Science','English'));

### INNER SUBQUERY ###

## 3. Show each Student and Class average marks
SELECT s_name,
(SELECT AVG(marks) from Students) as average_marks from Students;

## CORELATED SUBQUERY ##

## 4. Show students who score more than average of Thier class_id.
select s1.class_id,s1.s_name,s1.marks from Students s1
where s1.marks > (select avg(s2.marks) from students s2
where s1.class_id = s2.class_id);

select s1.class_id,s1.s_name,s1.marks from Students s1
where s1.marks = (select avg(s2.marks) from students s2
where s1.class_id = s2.class_id);

## EXISTS 

## 5. Select classes that have at least one student scoring more than 85.
select class_name
from Courses c
WHERE Exists(select 1
from Students s
WHERE s.class_id = c.class_id
and s.marks > 85);

select class_name
from Courses c
WHERE Exists(select 1
from Students s
WHERE s.class_id = c.class_id
and s.marks > 75);

SELECT * FROM Students;
