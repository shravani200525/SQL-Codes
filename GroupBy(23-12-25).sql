show databases;
use collegedb;

SHOW TABLES;

CREATE TABLE IF NOT EXISTS students(S_name VARCHAR(50), Class INT);
INSERT INTO students VALUES
('Ram',10),
('Sita',9),
('Amit',10),
('Neha',9),
('Kiran',10);

SELECT * FROM students;

SELECT Class, COUNT(S_name)
FROM students
GROUP BY Class
HAVING COUNT(S_name) > 2;
#HAVING Class = 10 AND COUNT(*) > 1;

SELECT Class, COUNT(S_name)
FROM students
WHERE S_name = 'Ram'
GROUP BY Class;

CREATE TABLE IF NOT EXISTS emp(Emp_name VARCHAR(50),Dept VARCHAR(50));
INSERT INTO emp VALUES
('Ravi','IT'),
('Meena','HR'),
('Arjun','IT'),
('Pooja','Finance'),
('Kiran','HR');

SELECT * FROM emp;

SELECT Dept, count(Emp_name)
FROM emp
GROUP BY Dept;

SELECT Emp_name, COUNT(Dept)
FROM emp
WHERE Dept = 'IT'
GROUP BY Emp_name;

CREATE TABLE IF NOT EXISTS Orders(Order_Id INT, City VARCHAR(50));
INSERT INTO Orders VALUES
(101,'Mumbai'),
(102,'Pune'),
(103,'Mumbai'),
(104,'Delhi'),
(105,'Pune');
SELECT * FROM Orders;

SELECT City, COUNT(*)
FROM Orders
GROUP BY City;

CREATE TABLE IF NOT EXISTS Product(Product VARCHAR(50), Category VARCHAR(50));
INSERT INTO Product VALUES
('Laptop','Electronics'),
('Shirt','Clothing'),
('Mobile','Electronics'),
('Jeans','Clothing'),
('Tablet','Electronics');
SELECT * FROM Product;

SELECT Category, COUNT(Product)
FROM Product
GROUP BY Category;

CREATE TABLE IF NOT EXISTS Movie(M_Name VARCHAR(40),Language VARCHAR(40));
INSERT INTO Movie VALUES
('RRR','Telugu'),
('Dangal','Hindi'),
('Bahubali','Telugu');
SELECT * FROM Movie;

SELECT Language, COUNT(M_Name)
FROM Movie
GROUP BY Language
ORDER BY Language;

SELECT Language, COUNT(M_Name)
FROM Movie
WHERE Language = 'Telugu'
GROUP BY Language;


#having is use in group by
#having use with aggregate fun
/*
JOIN IT JOIN 2 DIFF TABLE
id ke basis pe join hoga
outer join not supported in sql
then use union left union right.

*/