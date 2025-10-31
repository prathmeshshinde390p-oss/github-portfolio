create database demo;
use demo;
create table emp
(
e_id int,
e_name varchar(100),
e_city varchar (100),
DOB int,
phone_no int,
email varchar(50)
)
insert into emp values(1,'ram','satara',27,90,'ram@gmail.com');
insert into emp values(2,'sham','sangli',27,90,'ram@gmail.com');
insert into emp values(3,'kam','kohlapur',27,90,'ram@gmail.com');
insert into emp values(4,'dam','pune',27,90,'ram@gmail.com');
insert into emp values(5,'nam','mumbai',27,90,'ram@gmail.com');
insert into emp values(6,'yam','haidrabad',27,90,'ram@gmail.com');
insert into emp values(7,'tam','dehli',27,90,'ram@gmail.com');
insert into emp values(8,'aam','karad',27,90,'ram@gmail.com');
insert into emp values(9,'ham','patan',27,90,'ram@gmail.com');
insert into emp values(10,'oam','bihar',27,90,'ram@gmail.com');

select * from emp; 