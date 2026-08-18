use shopdb;
show tables;

select * from sales;

select emp_name,dept,salary,
Max(salary)over(Partition by dept) as max_salary from sales;

select emp_name,dept,salary,
Min(salary)over(Partition by dept) as max_salary from sales;

SELECT emp_id, emp_name, dept, salary,
count(*) over(partition by dept) from sales;

select emp_name,dept,salary,
avg(salary)over(Partition by dept) as avg_salary from sales;

select emp_name,dept,salary,
sum(salary)over(Partition by dept) as total_salary from sales;

insert into sales values(9,'Shravani','IT',50000,'Feb');

select emp_name,dept,salary,
ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) as New_number from sales;

select emp_name,dept,salary,
rank()OVER(PARTITION BY dept ORDER BY salary DESC) As New_rank from sales;

select emp_name,dept,salary,
LAG(salary) over(PARTITION BY emp_name ORDER BY sale_month) As Future_sal from sales;

### Assignment 1

# 1.Find the maximum and minimum salary per department using window functions.
select emp_name,dept,salary,
Max(salary)over(Partition by dept) as max_salary from sales;

select emp_name,dept,salary,
Min(salary)over(Partition by dept) as min_salary from sales;

# 2.Assign ROW_NUMBER to employees based on salary (highest first) within each department.
select emp_name,dept,salary,
ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) As Highest_row_num from sales;

# 3.Assign RANK to employees based on salary within each department.
select emp_name,dept,salary,
rank()OVER(PARTITION BY dept ORDER BY salary DESC) As sal_rank from sales;

# 4.Use LAG() to show previous month’s salary for each employee.
select emp_name,dept,salary,
LAG(salary) over(PARTITION BY emp_name ORDER BY sale_month) As pre_sal from sales;

# 5.Calculate salary growth (current − previous salary) for each employee.
select emp_name,dept,salary,
salary-LAG(salary) over(PARTITION BY emp_name ORDER BY salary) growth_sal from sales;

# 6. Display employees whose salary is equal to the department maximum.
select emp_name,dept,salary,
Max(salary)over(Partition by dept) as max_salary from sales;


SELECT emp_id, emp_name, dept, salary
FROM (SELECT emp_id,emp_name,dept,salary,
MAX(salary) OVER (PARTITION BY dept) AS dept_max_salary,
ROW_NUMBER() OVER (PARTITION BY dept, salary ORDER BY emp_id) AS rn
FROM sales) t
WHERE salary = dept_max_salary AND rn <= 2;

select * from sales_trans;