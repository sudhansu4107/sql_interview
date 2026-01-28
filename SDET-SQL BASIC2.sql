use top25;
show tables;

-- Perform Join between employees and departments
select * from employees;
select * from departments;

-- Perform Inner Join
select e.name, e.salary,e.dept_id from employees e inner join departments d on e.dept_id=d.dept_id;

-- Perform left Join
select name, salary from employees left join departments on employees.dept_id=departments.dept_id;

-- Perform Right Join 
select name, salary from employees right join departments on employees.dept_id=departments.dept_id;

-- self Join
select d1.dept_name,d1.location  from departments d1,departments d2  where d1.dept_id=d2.dept_id;


-- SQL constraints
-- primary key --> helps in identify each row in a table.
-- foreign key --> helps in identify each row in another table.

create table student (sno int(5) primary key, name varchar(10),marks int(4));
insert into student values(101,'sudhansu',98);
insert into student values(102,'minakhi',78);
insert into student values (103, 'kanchan',67);
select * from student;

create table library (sno int(5),book varchar(10),foreign key (sno) references student(sno) on delete cascade);
describe library;
insert into library values(101,'history');
insert into library values(102,'geography');
select * from library;
drop table library;
delete from student where sno=101;

-- SQL View
select * from student;
create view new_student as select * from student where name='minakhi';
select * from new_student;
drop view new_student;

-- Index [indexes are used to retrive the data from the database really fast only there is no view option] 
create index my_index on student(name);
drop index my_index on student;

-- Auto increment
create table germany (sno int(5) unique,name varchar(10));
drop table germany;
insert into germany values(101,'jerico');
insert into germany(name) value('beny');
select * from germany;