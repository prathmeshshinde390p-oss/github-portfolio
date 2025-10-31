create table new3
(
emp_id varchar (100) primary key,
emp_name varchar (100)	not null,
emp_address varchar (100) check (emp_address !='uttam nagar'),
emp_city varchar (100) check (emp_city in ('satara','mumbai','pune','sangli')) ,
emp_phone varchar (10) unique,
emp_email varchar (100) check (emp_email in ( '%@gmail.com' ,'%@yahoo.com')),
emp_doj varchar (100) 
)
insert into new3 values('E001','Adi sharma','shivaji nagar','satara','8594562158','%@gmail.com','27-01-2001');
select * from new3;
insert into new3 values('E002','Aditya sharma','masur','pune','9594562158','%@yahoo.com','27-02-2001');
insert into new3 values('E003','shubham gaikwad','shivaji nagar','mumbai','7594562158','%@gmail.com','27-01-2001');
insert into new3 values('E004','jivan barge','shivaji nagar','satara','7894562158','%@yahoo.com','27-01-2001');
insert into new3 values('E005','aditya shinde','shivaji nagar','satara','7584562158','%@gmail.com','27-01-2001');
insert into new3 values('E006','nayan jadhav','vagheshwar','sangli','7594582158','%@gmail.com','27-01-2001');
insert into new3 values('E007','suraj jadhav','shivaji nagar','satara','7594762158','%@yahoo.com','27-01-2001');
insert into new3 values('E008','tejash dhash','vanyachvadi','pune','7597562158','%@gmail.com','27-01-2001');
insert into new3 values('E009','samadhan sutar','vanyachvadi','pune','7594552158','%@gmail.com','27-01-2001');
insert into new3 values('E0010','sanket dhash','vanyachvadi','pune','7554562158','%@yahoo.com','27-01-2001');
insert into new3 values('E0011','gaurav kumbhar','shivaji nagar','satara','7594563158','%@gmail.com','27-01-2001');

select * from new3 where emp_id between 'E003' and 'E007';
select * from new3 where emp_id in('E001','E002');
select * from new3 where emp_id like 'E001%';
select * from new3 where emp_id >'E000'order by emp_city desc;
select * from new3 where emp_id >'E000'order by emp_city asc;
select * from new3 where emp_id >'E000'order by emp_city asc;
select * from new3 where emp_email not like '%yahoo.com';