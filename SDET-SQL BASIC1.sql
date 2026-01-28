-- Show all the tables
show databases;

-- Select the top25 DB
use top25;
show tables;
select * from employees;
describe employees;

-- Show all the unique records from employees;
select distinct salary,name from  employees;

-- alter a column
describe employees;

alter table employees modify column name char(15);

-- Add a new column as "surname"
alter table employees add column surname varchar(15);

-- Change its data type
alter table employees modify column surname char(10);

-- Drop the column from this table.
alter table employees drop column surname;

-- RENAME A COLUMN
alter table employees change column surname emp_surname char(10);

set autocommit=0;

create table demo (entry char(10), id int(2));
insert into demo values('first',1);
insert into demo values('second',2);
insert into demo values('third',3);
insert into demo values('forth',4);
insert into demo values('fifth',5);
insert into demo values('sixth',6);
insert into demo values('seventh',7);

-- Select and drop table demo
select * from demo;
drop table demo;
commit;
set sql_safe_updates=0;

-- Deleting row from a table
delete from demo where id in  (3,7);
rollback;

-- truncate rows from a table
truncate table demo;

-- Renaming a table in SQL
rename table demo to sample;
show tables;

-- String Functions
select trim('  welcome ');
select trim('A' from name) from employees;
select INSTR('Arjun','A') ;

-- Numeric function
select abs(-10);
select sqrt(25);
select mod(10,3);
select power(2,5);

select truncate(403434.345344,2);
select truncate(121,-2);

select greatest(100,200,300,400,567);
select least(34,66,78,4,42,67);

-- Date & Time Functions
select curdate();
select curtime();
select now();

show tables;

-- Group By Clause
select * from employees;
alter table employees drop column emp_surname;

-- Group By column name.
select dept_id,count(dept_id) as total_count from employees group by dept_id;

-- Group by clause is use to group records into summery groups based on common column value. 
-- Having clause is use to filter the o/p of the group by clause.
-- Order by clause is use to arrange the o/p into asc or desc order based a given column value

-- Normal flow of clause on SQL statement
-- Where --> Group By --> Having --> Order By



