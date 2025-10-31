use prathm;
create table ass5
(
Emp_id varchar (100) primary key,
Emp_name varchar (100) not null,
Emp_city varchar (100) check (Emp_city in ('satara','pune','mumbai','dehli','sangli','kolapur')),
Emp_doj varchar (100) not null,
Emp_dept varchar (100) check (Emp_dept in ('information technology','software','finance','marketing','hardware','production')),
Emp_salary int 
)
select * from ass5;
insert into ass5 values('E001','gaurav kumbhar','satara','27-01-2001','finance',25000);
insert into ass5 values('E002','prathmesh shinde','dehli','27-01-2001','information technology',75000),
('E003','kahna panskar','dehli','22-05-2001','software',55000),
('E004','aditya shinde','mumbai','19-04-2001','information technology',null),
('E005','jivan barge','dehli','12-09-2005','marketing',null),
('E006','tejash dhash','pune','01-08-2001','software',30000),
('E007','kundan budhe','kolapur','06-07-2001','production',null),
('E008','shubham gaikwad','pune','08-04-2004','hardware',50000),
('E009','samadhan sutar','mumbai','31-05-2007','marketing',null),
('E0010','sanket dhash','satara','15-02-2001','information technology',null),
('E0011','uday phalke','sangli','27-03-2009','production',45000),
('E0012','ankush dhebe','dehli','17-06-2011','software',30000),
('E0013','vishvjit kamble','sangli','16-11-2021','hardware',null),
('E0014','aditya karale','dehli','24-12-2021','information technology',null);

select Emp_id,Emp_name,Emp_city,Emp_doj,Emp_dept,emp_salary from ass5 where Emp_city='dehli';
select * from ass5 where Emp_salary is not null;