/*
Assignment 4: Simple E-commerce Database
Tasks
1.	Create a database ShopDB
2.	Create a table Products:
o	product_id product_name category price 
3.	Insert 5 products.
4.	Write queries:
o	Show all products
o	Show products of category “Electronics”
*/
use ShopDB;

CREATE TABLE IF NOT EXISTS Products(p_id int, p_name varchar(40), category varchar(50), price float);

INSERT INTO Products(p_id,p_name,category,price) VALUES
(1,'laptop','electronics',10000.00),
(2,'smartphone','electronics',5000.00),
(3,'headphones','accessories',250.00),
(4,'office chair','furniture',400.00),
(5,'coffee maker','kitchen',350.00);

SELECT * FROM Products;

SELECT * FROM Products WHERE category = 'electronics';

SELECT category, count(p_name)
FROM Products
GROUP BY category;

SELECT p_name, sum(price)
FROM Products
GROUP BY p_name
HAVING SUM(price) > 400;

SELECT p_name, min(price)
FROM Products
GROUP BY p_name
HAVING MIN(price)<=250;

SELECT p_name, max(price)
FROM Products
GROUP BY p_name
HAVING max(price)>=10000;

SELECT category, avg(price)
FROM Products
GROUP BY category;

select category, sum(price)
from Products
group by category
having avg(price) > 1000;

