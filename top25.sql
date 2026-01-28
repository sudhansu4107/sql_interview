-- [ create a database]
create database if not exists top25;

-- [ Pre required table ]
Create table Employee;

-- [Create table employee]
use top25;
create table employees ( emp_id int(3),name varchar(10),dept_id int(3),salary float(7),join_date date);

select * from employees;

insert into employees  values (1, 'Rahul',10,60000,'21-03-15');  
insert into employees  values (2, 'Anita',20,75000,'20-07-01');  
insert into employees  values (3, 'Vikram',10,50000,'2022-01-10');  
insert into employees  values (4, 'Neha',30,90000,'2019-11-20');  
insert into employees  values (5, 'Arjun',20,75000,'2021-06-15');  
insert into employees  values (6, 'Pooja',40,45000,'2023-02-01'); 

-- [Create table Departments]
create table departments (dept_id int(3),dept_name varchar (15),location varchar(15));
insert into departments values (10,'Engineering','Bangalore');
insert into departments values (20,'QA','Pune');
insert into departments values (30,'Finance','Mumbai');
insert into departments values (40,'Support','Chennai');
select * from departments;

-- [Create table customer]
create table customers(customer_id int(3),name varchar(10),city varchar(15));
insert into customers values(101,'amit','Delhi');
insert into customers values(102,'sneha','Mumbai');
insert into customers values(103,'Rohan','Pune');
insert into customers values(104,'Kiran','Bangalore');

select * from customers;

-- [Create Order]
create table orders (order_id int(4),customer_id int(3),amount float(7),order_date date);
insert into orders values (1001,101,12000,'2024-01-10');
insert into orders values (1002,102,8000,'2024-01-15');
insert into orders values (1003,101,6000,'2024-02-01');
insert into orders values (1004,103,15000,'2024-02-10');

select * from orders;

-- [Basic Queries] ----------------------------------------
show tables;

-- Q1> Fetch all employee records.
select * from employees;

-- Q2> Display employee names and salaries where salary is greater than 60,000.
select name, salary from employees where salary>60000;

-- Q3> Retrieve employees who joined after 2021-01-01.
select * from employees where join_date>'2021-01-01';

-- Q4> Fetch distinct department IDs from the employees table.
select distinct(dept_id) from employees;

-- [Sorting & Limiting] ---------------------------

-- Q5> List employees ordered by salary in descending order.
select * from employees order by salary desc;

-- Q6> Fetch top 2 highest paid employees.
select * from employees order by salary desc limit 2;

-- Q7> Retrieve employees ordered by join date (oldest first).
select * from employees order by join_date asc;

-- [Aggregation & Grouping] -------------

-- Q8> Find the total number of employees.
select count(*) from employees;

-- Q9> Find average salary of all employees.
select name,avg(salary) from employees group by name;

-- Q9> Display department-wise employee count.
select dept_id,count(*) from employees group by dept_id;

-- Q10> Display departments having more than one employee.
select dept_id, count(*) as total_emp from employees group by dept_id having total_emp>1;

-- [🔹JOIN-Based Questions (VERY IMPORTANT)]
select * from employees;
select * from departments;

-- Q1. Fetch employee name along with department name.	
select e.name,d.dept_name from employees e inner join departments d on e.dept_id=d.dept_id;

-- Q2. Display employee name, department name, and location.
select e.name,d.dept_name,d.location from employees e inner join departments d on e.dept_id=d.dept_id;

--  Q3 Find employees working in the QA department.
select e.name,d.dept_name from employees e inner join departments d on e.dept_id=d.dept_id where d.dept_name='QA';

-- Q4 Fetch employees whose department is located in Bangalore.
select e.name,d.location from employees e inner join departments d on e.dept_id=d.dept_id where d.location='Bangalore';

-- [🔹 Subqueries] -----------------------------------------------------------------------
-- Q15 Find employees earning more than the average salary.
select name,salary from employees where salary > (select sum(salary)/count(*) as mean from employees );

-- Q16 Retrieve employees who work in departments located in Mumbai.
select name from employees where dept_id in(select dept_id from departments where location='Mumbai');

-- Q17 Find the second highest salary from employees table.
select max(salary) from employees where salary <(select max(salary) from employees);

-- [🔹 Customer & Order Scenarios (Real QA Use-Cases)]
select * from orders;
select * from customers;
-- Q19 Fetch all customers who have placed at least one order.
select customer_id,count(customer_id) as order_count from orders group by customer_id having order_count>=1;

-- Find customers who have never placed an order.
select c.customer_id ,name from customers c left join orders o on c.customer_id=o.customer_id where o.customer_id is null;

-- Display customer name and total order amount.
select c.name , sum(o.amount) as order_amount from customers c  join orders o on c.customer_id=o.customer_id group by c.name;

-- Find customers whose total order value exceeds 10,000.
select customer_id,sum(amount) as order_amount from orders group by customer_id having order_amount>10000 ;

-- [🔹 Date-Based Questions]

-- Fetch orders placed in January 2024.
select * from orders where order_date between '2024-01-01' and '2024-01-31'; 	

-- Retrieve orders placed in the last 30 days (assume current date is 2024-02-15).
select * from orders where order_date < date('2024-02-15') and order_date >= date('2024-01-16');

-- [🔹 Data Quality / Validation (QA Favorite)]
select * from employees;
select * from departments;
select salary, count(*) as cnt from employees group by salary having cnt>1;

-- Check if any employee is mapped to a non-existing department.
-- Option-1
select name, dept_id from employees where dept_id Not In (select distinct(dept_id) from departments);
-- Option-2
select e.name, e.dept_id from employees e  join departments d on e.dept_id=d.dept_id where d.dept_id is null;
-- Option-3
select e.name,e.dept_id from employees e where not exists (select 1 from departments d where e.dept_id=d.dept_id);

-- Find orders with amount less than 10,000.
select * from orders;
select order_id , sum(amount) as total_amt from orders group by order_id having total_amt>10000;

-- [🔹 CASE WHEN / Reporting]
-- Categorise the employee with high, medium and low salary. 
select name,salary,
	case 
		when salary>80000 then 'HIGH'
        when salary between 60000 and 80000 then 'MEDIUM'
        when salary < 60000 then  'LOW'
	END as salary_band
from employees;

-- Write a query to increase salary by 10% for employees in Engineering.
set sql_safe_updates=0;
update employees set salary=salary*1.10 where dept_id IN (select dept_id from departments where dept_name='Engineering');
