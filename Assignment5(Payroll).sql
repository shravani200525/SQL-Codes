/*Assignment 5: Employee Payroll Database
Tasks
1.	Create PayrollDB
2.	Create table Employees:
o	emp_id name department salary 
3.	Insert sample employee details.
4.	Write queries:
o	Show employees with salary > 50,000
o	Increase salary of all employees by 5%
*/

CREATE DATABASE PayrollDB;
USE PayrollDB;
SHOW TABLES;
CREATE TABLE IF NOT EXISTS Employee(emp_id INT, emp_name VARCHAR(50), dept VARCHAR(50), salary INT);

INSERT INTO Employee(emp_id,emp_name,dept,salary) VALUES
(101,'Rohit Saraf','Computer Science',80000),
(102,'Darshan Rawal','Developer',60000),
(103,'Farhana','Tester',40000),
(104,'Gaurav Khanna','CEO',55000),
(105,'Pranit More','Manager',45000);
INSERT INTO Employee(emp_id,emp_name,dept,salary) VALUES
(106,'Sharad','Computer Science',35000),
(107,'Abhishek','Developer',65000);

SELECT * FROM Employee;

SELECT * FROM Employee WHERE salary > 50000;

SELECT emp_id,emp_name,salary * 0.05 AS New_sal FROM Employee;

SELECT dept,count(emp_name)
FROM Employee
GROUP BY dept;

SELECT dept, avg(salary)
FROM Employee
GROUP BY dept
having avg(salary)between 40000 AND 57500;



#08-jan
