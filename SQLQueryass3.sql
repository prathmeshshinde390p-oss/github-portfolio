use prathm;
create database demo5;
create table emp_new1(
emp_id varchar (100),
emp_name varchar(100),
emp_address varchar(100),
emp_dob date,
emp_phone varchar(10),
emp_emial varchar(100)

);
select * from emp_new1;
insert into emp_new1  values('E001','aditya varma','Satara','2001-01-27','9096223195','aditya@gmail.com');
insert into emp_new1  values('E002','aditya sharma','Satara','2001-01-27','9096223195','aditya@gmail.com'),
('E003','jivan varma','Satara','2001-01-27','9096223195','aditya@gmail.com'),
('E004','atharva varma','Satara','2003-01-27','9096223195','aditya@gmail.com'),
('E005','uday varma','Satara','2002-01-27','9096223195','aditya@gmail.com'),
('E006','ashitosh varma','Satara','2006-01-27','9096223195','aditya@gmail.com'),
('E007','kanahiya varma','Satara','2004-01-27','9096223195','aditya@gmail.com'),
('E008','shubham varma','Satara','2005-11-27','9096223195','aditya@gmail.com'),
('E009','gaurav varma','Satara','2001-11-27','9096223195','aditya@gmail.com'),
('E0010','pankaj varma','Satara','2001-01-17','9096223195','aditya@gmail.com');

create table emp_salary(
Eid varchar(100),
Depth varchar(100),
desi varchar(100),
doj date,
E_salary int

);
insert into emp_salary  values('E001','elecronics','maneger','2001-01-27',35000),
('E002','it','Employee','2001-01-28',45000),
('E003','Data analyst','Employee','2001-01-29',55000),
('E005','Qulity Check','Employee','2001-01-30',65000),
('E006','Data operator','project Head','2001-02-27',75000),
('E007','marketing','CEO','2001-03-27',85000),
('E008','sales','maneger','2001-04-27',55000);

select * from emp_new1 where emp_name like '%sharma';

update emp_salary  set E_salary = E_salary/10 + E_salary where desi='maneger';

select * from emp_salary;

create table emp1(
Eid varchar(100) primary key,
e_name varchar(100) not null,
e_address varchar(100)  check (e_address != 'uttam nagar'),
e_city varchar (100) check (e_city in ('satara','pune','mumbai','dehli')),
e_phone varchar(10) unique,
e_email varchar(100) check (e_email like ( '%@%.com')), 
s_dob varchar(20) check (s_dob <='27-01-2001' ) 

);
insert into emp1 values('E002','aditya sharma','shahu nagar','satara','9096223196','xyz@gmail.com','26-01-2001');
insert into emp1 values('E003','jivan sharma','sambhaji nagar','pune','9096223197','xyz@yahoo.com','26-01-2001');
insert into emp1 values('E004','kanahiya sharma','aditya nagar','mumbai','9096223198','xyz@gmail.com','26-01-2001');
insert into emp1 values('E005','uday sharma','uday nagar','pune','9096223199','xyz@gmail.com','26-01-2001');
insert into emp1 values('E006','sourabh sharma','satara road','dehli','9096223116','xyz@gmail.com','26-01-2001');
insert into emp1 values('E007','shubham sharma','rahu nagar','satara','9096223126','xyz@gmail.com','26-01-2001');
select * from emp1;


select * from [dbo].[ass5];

create table emp_sal2(
Eid varchar(100) ,
e_depth varchar(100) default 'temp'/* check(e_depth in ('hr','mis','ops','it admin','temp') )*/,
desi varchar(100) check (desi in('asso','mgr','vr','dir')),
e_basic int check (e_basic>=20000),
doj date

);
insert into emp_sal2 values('E001','hr','vr',20000,'2001-01-27');
select *from emp_sal2;

insert into emp_sal2 values('E002','','vr',20000,'2001-01-27');
