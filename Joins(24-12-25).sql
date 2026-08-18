CREATE DATABASE foodappdel;
SHOW DATABASES;

USE foodappdel;

CREATE TABLE IF NOT EXISTS Customers(customer_id INT,customer_name VARCHAR(50),city VARCHAR(50));

INSERT INTO Customers VALUES
(1,'Amit','Mumbai'),
(2,'Sneha','Pune'),
(3,'Rahul','Delhi'),
(4,'Neha','Banglore');
SELECT * FROM Customers;

CREATE TABLE IF NOT EXISTS Orders(order_id INT,customer_id INT,restaurant VARCHAR(40),amount INT);

INSERT INTO Orders VALUES
(101,1,'Dominos',500),
(102,2,'KFC',650),
(103,5,'Subway',400);
SELECT * FROM Orders;

SELECT c.customer_name,o.restaurant,o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id; # IT RETURN 1 AND 2 ND RECORD FROM BOTH TABLE.


SELECT c.customer_name,o.restaurant,o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id; # IT WILL RETURN FULL LEFT TABLE BUT SHOW NULL VALUES ON RECORD 3 AND 4

SELECT c.customer_name,o.restaurant,o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

#FULL OUTER JOIN(Everything)
SELECT c.customer_name,o.restaurant,o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
UNION
SELECT c.customer_name,o.restaurant,o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT c.customer_name,o.restaurant,o.amount
FROM  Orders o
INNER JOIN Customers c
ON o.customer_id = c.customer_id;

#cross join(all possible combination)
SELECT c.customer_name,o.restaurant
FROM Customers c
CROSS JOIN Orders o;

#LEFT JOIN(Customers without orders)
SELECT c.customer_id,c.customer_name
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.customer_id is NULL;

SELECT c.customer_name, o.customer_id,o.order_id,o.restaurant
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id is NULL;

# ASSIGNMENT 
# 1. increase the amount by 20%
SELECT order_id, amount * 0.20 AS increase_amt FROM Orders;

# 2. change the customer name of Rahul to Nitin
UPDATE Customers
SET customer_name  = 'Nitin'
WHERE customer_id = 3;
SELECT * FROM Customers;

# 3. Find the avg of the amount
SELECT AVG(amount) FROM Orders;

# 4. Change the column name city to Location
ALTER TABLE Customers
RENAME COLUMN city to Location;
select * from Customers;

# 5. Change the city bangalore to Delhi and city Pune to Mumbai
UPDATE Customers
SET Location = 'Delhi'
WHERE customer_id = 4;
SELECT * FROM Customers;

UPDATE Customers
SET Location = 'Mumbai'
WHERE customer_id = 2;
SELECT * FROM Customers;

# 6. Print the name of the customer that starts with 'N'
SELECT * FROM Customers
where customer_name REGEXP '^N';

# 7. Add a new column discount. Calculate 10% discount and all in this table for respective amount
ALTER TABLE Orders
ADD COLUMN Discount Float;
select * from Orders;
update Orders
SET Discount = amount * 0.10;

select * from Orders;


use BankLoanSys;
SHOW TABLES;
SELECT * FROM CUSTOMERS;
CREATE TABLE IF NOT EXISTS Loans(l_id INT,c_id INT,loan_type VARCHAR(50));
INSERT INTO Loans VALUES
(301,1,'Home'),
(302,2,'Car'),
(303,3,'Education'),
(304,1,'Personal'),
(305,5,'Home'),
(306,11,'Gold'),
(307,7,'Business'),
(308,12,'Car'),
(309,9,'Personal'),
(310,13,'Home');




CALL get_all_cust();