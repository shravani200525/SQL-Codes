SHOW DATABASES;
CREATE DATABASE CollegeDB;
USE CollegeDB;
CREATE TABLE IF NOT EXISTS Students(S_id INT PRIMARY KEY, S_name VARCHAR(20), age INT, course VARCHAR(30), fees INT);

select * from Students;

ALTER TABLE Students
ADD COLUMN email VARCHAR(50);

RENAME TABLE Students TO student_Info;
SELECT * FROM student_Info;
ALTER TABLE student_Info
DROP COLUMN age;

INSERT INTO student_Info(S_id, S_name,course, fees) VALUES
(101,'subhash','DA',58000),
(102,'Ravi','DS',60000),
(103,'Akash','DA',75000);

UPDATE student_Info
SET fees = 45000
WHERE S_id = 101;

DELETE FROM student_Info
WHERE S_name = 'Ravi';

DELETE FROM student_Info
WHERE S_id = 101;

DELETE FROM student_Info
WHERE S_id = 103;

DROP database collegedb;

CREATE TABLE Employee (
emp_id INT,
name VARCHAR(20),
salary INT );
INSERT INTO Employee VALUES (1, 'Amit', 30000);
INSERT INTO Employee VALUES (2, 'Neha', 40000);
INSERT INTO Employee VALUES (3, 'Ravi', 35000);
SELECT * FROM Employee;

SELECT name, salary
FROM Employee
WHERE salary > 35000;

UPDATE Employee
SET salary = salary + 5000
WHERE emp_id = 1;
SELECT * FROM Employee;


DELETE FROM Employee 
WHERE emp_id = 2;
SELECT * FROM Employee;

CREATE TABLE Marks (
roll_no INT,
marks INT);
INSERT INTO Marks VALUES (1, 80);
INSERT INTO Marks VALUES (2, NULL);
INSERT INTO Marks VALUES (3, 70);

SELECT roll_no
FROM Marks
WHERE marks IS NULL;
