create table supplier
(
s_id varchar(100),
s_name varchar(100) not null,
s_address varchar(100) not null,
s_city varchar (100) check (s_city in('dehli','mumbai','pune','satara')),
s_phone varchar(10) unique,
s_email varchar (100)
);

insert into supplier values ('S001','prathmesh shinde','masur','satara','9096223195','prathmeshshinde390p@gmail.com'),
('S002','aditya shinde','masur','dehli','9196223195','adityashinde@gmail.com'),
('S003','gaurav kumbhar','masur','pune','9296223195','gauravkumbhar@gmail.com'),
('S004','kanahiya panaskar','satara','satara','9396223195','kanahiyapanaskar42@gmail.com'),
('S005','sanket dhash','vanyachiwadi','pune','9496223195','sanketdhash@gmail.com'),
('S006','tejash dhash','vanyachiwadi','dehli','9596223195','tejashdhash@gmail.com'),
('S007','samadhan sutar','vanyachiwadi','mumbai','9696223195','samadhansutar.com'),
('S008','omkar khude','masur','satara','9796223195','omkarkhude@gmail.com'),
('S009','uday phalke','satara road','mumbai','9896223195','udayphalke@gmail.com'),
('S0010','nishant varnekar','satara','pune','9996223195','nishantvarnekar390p@gmail.com'),
('S0011','shubham gaikwad','masur','satara','9016223195','shubhamgaikwad@gmail.com'),
('S0012','jivan barge','masur','satara','9026223195','jivanbarge@gmail.com');
select * from supplier;

create table p_product
(
p_id varchar (100),
p_discreption varchar(100) not null,
p_price int check (p_price >0),
p_catagory varchar(100) check (p_catagory in ('it','health','clothing')) ,
s_id varchar(100),
);

insert into p_product values ('P001','microwave',2500,'it','S001'),
('P002','headphone',500,'it','S002'),
('P003','mobile',35000,'it','S003'),
('P004','handglubs',500,'health','S004'),
('P005','AC',25000,'it','S005'),
('P006','washing machine',20000,'it','S006'),
('P007','T-shart',2000,'clothing','S007'),
('P008','shoes',2500,'clothing','S008'),
('P009','medicines',2500,'health','S009'),
('P0010','electic car',250000,'it','S0010'),
('P0011','colget',200,'health','S0011'),
('P0012','microwave doubble',2500,'it','S0012');
select * from p_product

create table stock
(
p_id varchar(100),
s_qty int check(s_qty >=0),
s_rl int check(s_rl>0),
moq int check (moq>=5)
);
insert into stock values('P001',5544,565,12);
insert into stock values('P002',544,465,122),
('P003',5444,5645,102),
('P004',2544,5665,132),
('P005',3544,5865,125),
('P006',4544,765,142),
('P007',6544,5765,127),
('P008',7544,5685,192),
('P009',8544,5965,812),
('P0010',9544,5065,512);
select * from stock;

create table orders
(
o_id varchar(100),
o_date varchar(100),
p_id varchar(100),
c_id varchar(100),
o_qty int check(o_qty>=1)
);
insert into orders values('O001','22-02-2024','P001','C001',25);
insert into orders values('O002','24-02-2024','P002','C002',250),
('O003','25-03-2024','P003','C003',2540),
('O004','23-04-2024','P004','C004',350),
('O005','10-10-2024','P005','C005',450),
('O006','12-09-2024','P006','C006',550),
('O007','04-02-2024','P007','C007',650),
('O008','01-03-2024','P008','C008',750),
('O009','27-08-2024','P009','C009',850),
('O0010','30-06-2024','P0010','C0010',50),
('O0011','06-03-2024','P0011','C0011',950);
select * from orders;

create table custmer
(
c_id varchar(100),
c_name varchar (100) not null,
c_adress varchar (100) not null,
c_city varchar(100) not null,
c_phone varchar(10) unique,
c_email varchar (100) not null,
c_dob varchar (100)
);
insert into custmer values
('C001','omkar khude','masur','satara','9796223195','omkarkhude@gmail.com','25-01-2001'),
('C002','uday phalke','satara road','mumbai','9896223195','udayphalke@gmail.com','65-02-2000'),
('C003','nishant varnekar','satara','pune','9996223195','nishantvarnekar390p@gmail.com','11-01-2003'),
('C004','shubham gaikwad','masur','satara','9016923195','shubhamgaikwad@gmail.com','23-01-2001'),
('C005','aditya shinde','masur','satara','9026623195','adityashinde@gmail.com','21-10-2003'),
('C006','adi sharma','masur','satara','9026263195','adisharma@gmail.com','27-10-2001'),
('C007','jivan varma','masur','satara','9026223895','jivanvarma@gmail.com','12-01-2002'),
('C008','vishwajit kamble','masur','satara','9026223175','vishwajitkamble@gmail.com','11-01-2005'),
('C009','kartik yadav','masur','satara','9026223165','kartikyadav@gmail.com','11-01-2002'),
('C0010','vignesh dhash','masur','satara','9026223195','vigneshdhash@gmail.com','19-06-2001'),
('C0011','aditya karale','masur','satara','9026523195','adityakarale@gmail.com','16-08-2001');
select * from custmer;
select* from stock;
select * from orders;
select * from p_product;
select * from supplier;