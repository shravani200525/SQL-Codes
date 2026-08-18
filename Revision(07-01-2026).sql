CREATE DATABASE revisionHospital;
USE revisionHospital;

# *********** Task 1 Hospital Management System (Primary Key & Foreign Key) **************

CREATE TABLE IF NOT EXISTS Doctors(D_id INT PRIMARY KEY, D_name VARCHAR(50),Specialization varchar(50));
INSERT INTO Doctors Values
(1,'Dr.Parth','cardiology'),
(2,'Dr.Mehta','Neurology'),
(3,'Dr.sen','oncology');
select * from Doctors;
CREATE TABLE IF NOT EXISTS Patient(P_id INT PRIMARY KEY,P_name varchar(50),D_id INT ,FOREIGN KEY(D_id) REFERENCES Doctors(D_id));
INSERT INTO Patient Values
(101,'Paras',1),
(102,'Prasad',2),
(103,'Anjali',3);
select * from Patient;
INSERT INTO Patient Values(104,'Pratik',5); #Error

# *********** Task 2 Online Learning Platform (Primary Key & Foreign Key)**************

CREATE TABLE IF NOT EXISTS Courses(C_id INT PRIMARY KEY, C_name VARCHAR(50));
INSERT INTO Courses Values
(1,'Data Analytics'),
(2,'Data Science'),
(3,'Cyber Security');
select * from Courses;
CREATE TABLE IF NOT EXISTS Enrollment(E_id INT PRIMARY KEY,S_name varchar(50),C_id INT ,FOREIGN KEY(C_id) REFERENCES Courses(C_id));
INSERT INTO Enrollment Values
(101,'Swaraj',1),
(102,'Varsha',2),
(103,'Pratik',3);
select * from Enrollment;

INSERT INTO Enrollment Values(104,'Tanu',5); #Error

