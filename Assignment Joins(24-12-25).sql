#ONLINE COURSE PROGRAM
CREATE DATABASE OnlineCourse;

USE OnlineCourse;

CREATE TABLE IF NOT EXISTS Instructor(inst_id INT, inst_name VARCHAR(50),expertise VARCHAR(50));
INSERT INTO Instructor VALUES
(1,'Aarti','Python'),
(2,'Mohan','SQL'),
(3,'Kunal','Data Science'),
(4,'Riya','AI'),
(5,'Suresh','Java'),
(6,'Pooja','Excel'),
(7,'Nikhil','Power BI'),
(8,'Tanya','ML'),
(9,'Arjun','Cloud'),
(10,'Neel','DevOps');
SELECT * FROM Instructor;

CREATE TABLE IF NOT EXISTS Courses(course_id INT, inst_id INT,course_name VARCHAR(50));
INSERT INTO Courses VALUES
(101,1,'Python Basics'),
(102,2,'Advanced SQL'),
(103,3,'Data Analytics'),
(104,4,'AI Foundations'),
(105,2,'SQL for BI'),
(106,6,'Excel Mastery'),
(107,11,'Cyber Security'),
(108,7,'Power BI'),
(109,8,'Machine Learning'),
(110,12,'Blockchain');
SELECT * FROM Courses;

