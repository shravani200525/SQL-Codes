/*Assignment 1: Create a Student Management Database
1.	Create a database named SchoolDB
2.	Create a table Students with fields:
o	student_id name age grade 
3.	Insert 5 sample students.
4.	Write queries to:
Display all records
Display only names and grades
Show students whose age > 15
*/

show databases;
create database schooldb;

use schooldb;
show tables;

create table if not exists students(stud_id int, stud_name varchar(10), age int, grade varchar(5));

insert into students(stud_id, stud_name, age, grade) values (1, 'Shravani', 20, 'A');
insert into students(stud_id, stud_name, age, grade) values (2, 'Sejal', 21, 'B');
insert into students(stud_id, stud_name, age, grade) values (3, 'Aditya', 22, 'C');
insert into students(stud_id, stud_name, age, grade) values (4, 'Yash', 20, 'A');
insert into students(stud_id, stud_name, age, grade) values (5, 'Minal', 20,'A');

#Display all recordscust
select * from students;

#Display only names and grades
SELECT stud_name, grade FROM students;

#Show students whose age < 15
SELECT * FROM students WHERE age > 15;



    
    