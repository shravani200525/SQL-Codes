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