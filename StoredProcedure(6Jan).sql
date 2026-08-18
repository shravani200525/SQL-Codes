show databases;
USE foodappdel;

SHOW TABLES;
# whst is use of delimiter
DELIMITER //
CREATE PROCEDURE get_all_cust()
BEGIN
	SELECT * FROM Customers;
END //
DELIMITER ;

#create a procedure with the name cust_location only mumbai
DELIMITER //
CREATE PROCEDURE cust_location()
BEGIN
	SELECT * FROM Customers
	WHERE Location = 'Mumbai';
END //
DELIMITER ;
CALL cust_location();
CALL get_all_cust();

#3rd 
DELIMITER //
CREATE procedure give_disc()
BEGIN
	UPDATE Orders
    SET amount = amount - (amount * 0.28)
    where amount > 500;
END //
DELIMITER ;
CALL give_disc();

DELIMITER //
CREATE procedure update_discount(IN id INT)
BEGIN
	UPDATE Orders
    SET amount = amount - (amount * 0.28)
    where customer_id = id and MAX(amount)>500;
END //
DELIMITER ;
CALL update_discount(2);
select * from Orders;


use schooldb;
show tables;

select * from students;

#Task 
# 1. create a stored procedured named show all students
# 2. The procedure should display all student records
# 3. 
DELIMITER //
CREATE PROCEDURE show_all_stud()
BEGIN
	select * from students;
END //
DELIMITER ;
CALL show_all_stud();

# task 2
use payrolldb;
show tables;
select * from emp;

DELIMITER //
CREATE PROCEDURE get_employee(IN dept100 VARCHAR(100))
BEGIN
	select * from emp
    WHERE Dept = dept100;
END //
DELIMITER ;
CALL get_employee('CEO');
CALL get_employee('Manager');

# task3
use collegedb;
SHOW TABLES;
DROP PROCEDURE DEMo;
DELIMITER //
CREATE PROCEDURE Calculate_total(IN price1 INT, quantity1 INT)
BEGIN
	SELECT price * quantity AS TOTAL_AMT
    FROM demo_operators;
END //
DELIMITER ;
CALL Calculate_total(50,2); 
select * from demo_operators;