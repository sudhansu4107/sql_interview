use top25;
show tables;

select * from employees;
select distinct(dept_id) from employees;

-- Integrity Constraints --
-- constraints in SQL are used to ensure the rules on data present inside the tabel

-- A view is a virtual table, that is created on the result set of a select statement.

-- A view has row, column like the real table, the field in view are coming from one or more table.

-- You can add Agg fnction, Where , join on a view like a real table.

-- create view view_name as select * from table_name;
-- drop view view_name.

-- index are created to make the Database operation sch as Seach and Quering faster. we can view the indedx , we can query and search data using the index
-- create index index_name on table_name('column_name') 
-- drop index index_name on table_name
