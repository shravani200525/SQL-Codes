show databases;
create database schooldb;
use schooldb;
show tables;

create table if not exists students(stud_id int, stud_name varchar(10), age int, grade varchar(5));

insert into students(stud_id, stud_name, age, grade) values (1, 'Shravani', 20, 'A');
insert into students(stud_id, stud_name, age, grade) values (2, 'Sejal', 21, 'B');
insert into students(stud_id, stud_name, age, grade) values (3, 'Aditya', 22, 'C');
insert into students(stud_id, stud_name, age, grade) values (4, 'Yash', 20, 'A');

insert into students(stud_id, stud_name, age, grade) values (5, 'Minal', 20,'A'), (6,'Paras',22,'A');
insert into students(stud_id, stud_name, age, grade) values (7, 'Shital', 20, 'A');

select * from students;

delete from students where (stud_id = 6);







/*
1. Create a database LibraryDB
2. Create a table books:
	Book_id
    title
    author
    price */
    
    
create database LibraryDB;
use LibraryDB;

show tables;

create table if not exists Books(Book_id int, title varchar(20), author varchar(10), price int);
insert into Books(Book_id,title,author,price)  values (101,'C','Dennis',250);
insert into Books(Book_id,title,author,price)  values (102, 'cpp', 'Bjarne',300);
insert into Books(Book_id,title,author,price)  values (103,'python','Guido',350);
insert into Books(Book_id,title,author,price)  values (104,'java','James',400);
insert into Books(Book_id,title,author,price)  values (105, 'Networking','Andrew',100);

select * from Books;