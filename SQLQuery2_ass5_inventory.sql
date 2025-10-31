create table supplier(
S_id varchar(100) primary key,
S_name varchar(100) not null,
s_address varchar (100) not null,
s_city varchar (100) check (s_city in('pune','mumbai','satara','sangli')),
s_phone varchar (100) unique,
s_email varchar(100) check (s_email like '%@%.com'),
);

select * from supplier;
insert into supplier values('S001','aditya shinde','shivaji nagar','satara','7709746930','aditya@gmail.com'),
('S002','knahiya panaskar','gol maruti','satara','7779746930','kanhiya@gmail.com'),
('S003','prathmesh shinde','shivaji nagar','pune','7809746930','prathmesh@gmail.com'),
('S004','shubham gaikwad','viman nagar','pune','7909746930','shubham@gmail.com'),
('S005','uday phalke','thane','mumbai','7709746990','uday@gmail.com');

create table product1(
p_id varchar(100) primary key,
p_description varchar(100) not null,
p_price int check (p_price >0),
p_catagory varchar(100) check (p_catagory in('it','hc','ha')),
S_id varchar(100),
foreign key (S_id) references supplier(S_id)
);
select * from product1;

insert into product1 values('P001','AC',30000,'it','S001'),
('P002','FAN',3000,'it','S002'),
('P003','TV',40000,'it','S003'),
('P004','Remote',500,'it','S004'),
('P005','Laptop',60000,'it','S005');

create table stock(
p_id varchar(100),
s_qty int check (s_qty>=0),
rol int check (rol>0),
moq int check (moq>=5)
foreign key (p_id) references product1(p_id)

);
select * from stock;
insert into stock values('P001','5','55','100'),
('P002','7','5','10'),
('P003','6','45','700'),
('P004','8','56','800'),
('P005','3','75','110');


create table custmer1(
c_id varchar(100) primary key,
c_name varchar(100) not null,
c_addres varchar(100) not null,
c_city varchar (100) not null,
c_phone varchar (100) not null,
c_email varchar (100) not null,
c_dob int check (c_dob<01-01-2000)
);

select * from custmer1;

insert into custmer1 values('C001','jivan barge','shivaji nagar','satara','8459245845','jivan@gmail.com',01-02-2000);

insert into custmer1 values('C002','ashitosh shinde','viman nagar','pune','8459245845','jivan@gmail.com',01-02-2000);

insert into custmer1 values('C003','saurabh kharat','masur','satara','8459245845','jivan@gmail.com',01-02-2000);

insert into custmer1 values('C004','omkar khude','thane','mumbai','8459245845','jivan@gmail.com',01-02-2000);

insert into custmer1 values('C005','sanket dhash','karad','satara','8459245845','jivan@gmail.com',01-02-2000);

create table order1 (
o_id varchar(100),
o_date int,
p_id varchar(100),
foreign key (p_id) references product1(p_id),
c_id varchar(100),
foreign key (c_id) references custmer1(c_id),
o_qty int check(o_qty >=1)
);

select * from order1;
insert into order1 values('O001',05-01-2002,'P001','C001',10),
('O002',05-01-2002,'P002','C002',102),
('O003',05-01-2002,'P003','C003',104),
('O004',05-01-2002,'P004','C004',106),
('O005',05-01-2002,'P005','C005',108);


select * from order1;

select * from custmer1;

select * from supplier;

select * from stock;

select * from order1;