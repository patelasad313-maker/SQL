use hr;
-- Q1 Write a SQL query to find the number of employees hired in each year.
select count(employee_id), year(hire_date) from employees group by year(hire_date);

-- Q2 Write a SQL query to find the number of employees in each department.
select count(employee_id),department_id from employees group by department_id;

-- Q3 Write a SQL query to find the department with the highest total salary.
select sum(salary) as high_sal,department_id from employees group by department_id order by high_sal desc limit 1;

-- Q 4  Write a query to list the number of jobs available in the employees table.
select count(department_id), job_id from employees group by job_id ;

-- Q 5 Write a query to get the total salaries payable to employees.
select sum(salary) as total_sal from employees;

-- Q 6 Write a query to get the minimum salary from the employees table.
select min(salary) as min_sal from employees order by min_sal desc limit 1;

-- Q 7 Write a query to get the maximum salary of an employee working as a Programmer. 
select max(max_salary) as max_sal from jobs where job_title='Programmer';

-- Q  8 Write a query to get the average salary and number of employees working the department 90. 
select avg(salary) as avg_sal,count(*) from employees where department_id=90;

-- Q  9 Write a query to get the highest, lowest, sum, and average salary of all employees. 
select avg(salary) ,sum(salary) ,min(salary), max(salary)from employees ; 

-- Q 10 Write a query to get the number of employees with the same job
select count(employee_id), job_id from employees group by job_id;

-- Q 11 Write a query to get the difference between the highest and lowest salaries. 
select max(salary) - min(salary) as diff_sal from employees;

-- Q 12 Write a query to find the manager ID and the salary of the lowest-paid employee for that manager. 
SELECT manager_id, min(salary) from employees group by manager_id ; 

-- Q 13 Write a query to get the department ID and the total salary payable in each department.
select sum(salary),department_id from employees group by department_id;

-- Q 14 Write a query to get the average salary for each job ID excluding programmer. 
select avg(salary) , job_id from employees  where job_id != 'IT_PROG'group by job_id;

-- Q 15 Write a query to get the total salary, maximum, minimum, average salary of employees (job ID wise), for department ID 90 only. 
select sum(salary),max(salary),min(salary),avg(salary),job_id from employees where job_id = 90 group by job_id;

-- Q 16 Write a query to get the job ID and maximum salary of the employees where maximum salary is greater than or equal to $4000.
select max(salary)as max_sal, job_id from employees  group by job_id having max_sal>=4000;

-- Q 17 Write a query to get the average salary for all departments employing more than 10 employees. 
select department_id, avg(salary) from employees group by department_id having department_id= ((count(*))>10);

show tables;
select * from employees;
