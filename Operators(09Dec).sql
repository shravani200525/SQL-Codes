show databases;
use collegedb;
#Create a table with name demo_op
SHOW TABLES;
CREATE TABLE IF NOT EXISTS demo_operators(product_id int, product_name varchar(20),price int, quantity int);

INSERT INTO demo_operators(product_id,product_name,price,quantity) values
(1,'Pen',10,5),
(2, 'Notebook', 50,2),
(3, 'Pencil', 5, 10),
(4, 'Bag', 500, 1),
(5, 'Eraser', 3, 4);

SELECT * FROM demo_operators;

#1. Add 10 to the price of each product.
SELECT product_name, price + 20 AS new_price FROM demo_operators;
SELECT product_name, price -20 AS new_price FROM demo_operators;
SELECT product_name, price / 20 AS new_price FROM demo_operators;
SELECT product_name, price * 10 AS new_price FROM demo_operators;
# new_price is just for reference it will not make any changes in the original table.

#2. Multiply price and quantity to find total cost of each product.alter
SELECT product_name, New_price * quantity AS total_cost FROM demo_operators;

#3. Divide price by 2 and show the result.
SELECT product_name, price / (((2 * 6)-7)/10)+100 AS half_price FROM demo_operators;
SELECT price * (10) AS Double_price FROM  demo_operators; # product name nhi liya toh sirf price ka column display hoga.

/*
price / (12) 
price / (12 -7) = 5
price / (5/10) = 0.5
price / 0.5 + 100 = 100.5
10/100.5
*/

#4. Increase all price by 20% and display new price
SELECT product_name, price * 0.20 AS increased_price FROM demo_operators;

#5 display the square of price
SELECT product_name, price * price AS Square_price FROM demo_operators; #10*10 =100



#replace price column with final price
select * from demo_operators;
ALTER TABLE demo_operators
RENAME COLUMN New_price to final_price;

UPDATE demo_operators
SET final_price = 10; #it will not change column name and change the data of the price column.alter

#delete column
ALTER TABLE demo_operators
DROP COLUMN final_price;

#add new colummn
ALTER TABLE demo_operators
ADD COLUMN New_price FLOAT;

ALTER TABLE demo_operators
ADD COLUMN quantity INT;

#add values in new columns
UPDATE demo_operators
SET New_price = 20
WHERE product_id = 1;

UPDATE demo_operators
SET New_price = 50.90
WHERE product_id = 2;

UPDATE demo_operators
SET New_price = 5.89
WHERE product_id = 3;

UPDATE demo_operators
SET New_price = 546.90
WHERE product_id = 4;

UPDATE demo_operators
SET New_price = 3.98
WHERE product_id = 5;

UPDATE demo_operators
SET quantity = 2
WHERE product_id = 1;

UPDATE demo_operators
SET quantity = 3
WHERE product_id = 2;

UPDATE demo_operators
SET quantity = 4
WHERE product_id = 3;

UPDATE demo_operators
SET quantity = 1
WHERE product_id = 4;

UPDATE demo_operators
SET quantity = 5
WHERE product_id = 5;

#REGULAR EXPRESSION
#STARTS WITH P
SELECT * FROM demo_operators
WHERE product_name REGEXP '^P';

#ENDS WITH
SELECT * FROM demo_operators
WHERE product_name REGEXP 'l$';

#Match any of several patterns
SELECT * FROM demo_operators
WHERE product_name REGEXP 'Pen|Bag';

#Math using character set(class)
SELECT * FROM demo_operators
WHERE product_name REGEXP '^[A-N]'; # starts with any capital letter

#Match digits
SELECT * FROM demo_operators
WHERE product_id REGEXP '[0-3]';

SELECT * FROM demo_operators
WHERE product_name REGEXP '[0-9]'; #blank table print because name has no value with number.

#Membership Operator (IN/NOT IN)
#1) IN(value must match one of the list
SELECT * FROM demo_operators
WHERE quantity IN (5,3,4);

#2) NOT IN
SELECT * FROM demo_operators
WHERE quantity NOT IN (2,1);


#BETWEEN
SELECT * FROM demo_operators 
WHERE New_price BETWEEN 10 AND 50;