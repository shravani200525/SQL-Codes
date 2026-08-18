/*Assignment 2: Create a Library Database
1.	Create a database LibraryDB
2.	Create a table Books:
o	book_id title author price 
3.	Insert 4–5 books.
4.	Write queries to:
Show all books
Show books costing more than 300
Show books written by “APJ Abdul Kalam”
*/

create database LibraryDB;
use LibraryDB;

show tables;

create table if not exists Books(Book_id int, title varchar(20), author varchar(10), price int);
insert into Books(Book_id,title,author,price)  values (101,'C','Dennis',250);
insert into Books(Book_id,title,author,price)  values (102, 'cpp', 'Bjarne',300);
insert into Books(Book_id,title,author,price)  values (103,'python','Guido',350);
insert into Books(Book_id,title,author,price)  values (104,'java','James',400);
insert into Books(Book_id,title,author,price)  values (105, 'Networking','Andrew',100);
insert into Books(Book_id,title,author,price)  values (106, 'Read&Shine','AbdulKalam',200);

select * from Books;

#Show books costing more than 300
SELECT * FROM Books WHERE price > 300;

#Show books written by “APJ Abdul Kalam”
SELECT * FROM Books WHERE author = 'Abdulkalam';
