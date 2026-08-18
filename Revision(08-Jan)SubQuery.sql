use onlinecourse;
show tables;
select * from courses;
select * from instructor;

# Question 1 
SELECT i.inst_name,c.course_name
FROM Instructor i
LEFT JOIN Courses c
ON i.inst_id = c.inst_id;

# Question 2
SELECT c.course_name,i.inst_name
FROM Instructor i
RIGHT JOIN Courses c
ON i.inst_id = c.inst_id;

# Question 3
SELECT i.inst_name,c.course_name
FROM Instructor i
INNER JOIN Courses c
ON i.inst_id = c.inst_id;

# Question 4
SELECT i.inst_name,c.course_name
FROM Instructor i
LEFT JOIN Courses c
ON i.inst_id = c.inst_id
UNION
SELECT i.inst_name,c.course_name
FROM Instructor i
INNER JOIN Courses c
ON i.inst_id = c.inst_id;

# Question 5
SELECT i.inst_name,c.course_name
FROM Instructor i
INNER JOIN Courses c
ON i.inst_id = c.inst_id;



# *************** Sub-Query ***************
use payrolldb;
show tables;

select * from Employee;
# 1.
select emp_name
from Employee
where salary < (SELECT AVG(salary) from Employee);

# 2. return 2nd highest salary
select emp_name,salary from Employee
where salary = (select salary from Employee
order by salary desc
limit 1 offset 1);

# 3. max sal with each dept
select e1.emp_name,e1.salary,e1.dept
FROM Employee e1
where salary = 
(SELECT MAX(salary) from Employee e2 
where e1.dept=e2.dept);

# 4. 
select e1.emp_name,e1.salary,e1.dept
from Employee e1
where salary >= (select avg(salary) from Employee e2 where e1.dept = e2.dept);