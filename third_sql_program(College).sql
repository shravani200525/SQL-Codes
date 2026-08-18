/*create a database CollegeDB
Create table Departments
* Dept_id
* Dept_name
* location

Crete table instructor
*Inst_id
* inst_name
* email 

add data of 4 departments in dept table
add data of 5 instructors in instructor table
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

SELECT * FROM Instructors WHERE inst_name = 'Rohit Saraf';

SELECT * FROM Departments WHERE  location = 'Pune' and Dept_name = 'Computer Science';

SELECT * FROM Departments WHERE  location = 'Pune' or Dept_name = 'Computer Science';

UPDATE Departments SET location AS loc;
