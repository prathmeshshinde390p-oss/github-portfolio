create table employee_manager
(
e_id int,
e_name varchar (100),
manager_id int
);
insert into employee_manager values(1,'prathm',4),
(2,'kahna',1),
(3,'aditya',2),
(4,'shubham',3),
(5,'pranav',4),
(6,'rohit',5);
select * from employee_manager;

select e.e_name as employee_name,e1.e_name as manager_name
from employee_manager e, employee_manager e1
where e.manager_id=e1.e_id;

select *  from DimProduct ;
select *  from [dbo].[FactResellerSales];



