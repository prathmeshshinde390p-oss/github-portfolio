use prathm;
create table cart_join1 
(
country_code int,
country_name varchar(100)
)
create table cart_join2 
(
country_code int,
country_name varchar(100)
)


insert into cart_join1 values(1,'france'),
(2,'thailand'),
(3,'china'),
(4,'japan'),
(5,'indian');

insert into cart_join2 values(6,'italy'),
(7,'USA'),
(8,'south corea'),
(9,'North corea'),
(10,'pakistan');

select * from cart_join1;
select * from cart_join2;

select cart_join1.country_name,cart_join2.country_name
from cart_join1 cross join cart_join2;



select * from [dbo].[DimCustomer]
select 