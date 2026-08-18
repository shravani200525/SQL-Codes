/*
Assignment 3: College Department Database
1.	Create database CollegeDB
2.	Create tables:
DEPARTMENTS
•	dept_id dept_name location 
INSTRUCTORS
•	inst_id name email 
3.	Insert sample data into both tables.
4.	Write queries to:
o	Show all instructors with their department name (JOIN)
o	Show instructors in “Computer Science” department
*/
show databases;
create database CollegeDB;
use CollegeDB;
show tables;

create table if not exists Departments(Dept_id int, Dept_name varchar(50), location varchar(50));
insert into Departments(Dept_id, Dept_name, location) values
(1,'Computer Science','Pune'),
(2,'Manager','Mumbai'),
(3, 'Tester','Raipur'),
(4,'Developer','Banglore');
select * from Departments;

create table if not exists Instructors(Inst_id int, inst_name varchar(20), email varchar(30));
insert into Instructors(Inst_id,inst_name,email) values 
(11,'Aakash Sharma','akash123@gmail.com'),
(12,'Neha Kulkarni','neha34567@gmail.com'),
(13,'Rohan Patil','Rohan09876@gmail.com'),
(14,'Vikram Singh','Vikram852@gmail.com'),
(15,'Rohit Saraf','Rohit8@gmail.com');
select * from Instructors;
