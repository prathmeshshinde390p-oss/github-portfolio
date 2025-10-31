create database new;
use new;
create table emp_table
(
emp_id int,
emp_name varchar(100),
emp_age int,
emp_salary varchar(52)
)
select * from emp_table;

--add new employee details
insert into emp_table values(1,'ram',20,'pune');
insert into emp_table values(2,'sham',25,'satara');
select * from emp_table;

select emp_name,emp_id from emp_table;

alter table emp_table
add  emp_department varchar(20);
select * from emp_table;
insert into emp_table values(3,'varsha',21,'nashik')
insert into emp_table values(4,'harshd',22,'dehli')
insert into emp_table values(5,'hitesha',23,'mumbai')
alter table emp_table
drop column emp_department;

alter table emp_table
add emp_dept varchar(50);
select * from emp_table where emp_id=1;
update emp_table set emp_dept='finance';
select * from emp_table where emp_id=2;
update emp_table set emp_dept='Software Devlopers';

update emp_table set emp_dept='IT' where emp_id=3;
update emp_table set emp_dept='software' where emp_id=1;
update emp_table set emp_dept='purches' where emp_id=4;