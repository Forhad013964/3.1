create database life_care;
use life_care;
show databases;

create table life_care_BD
( patient_id int primary key ,
  patient_name varchar(20),
  patient_address varchar (10)
);

insert into life_care_BD 
value 
( 01,'Avi','USA'),
(02,'Shrabanti','Australia'),
(03,'Palak','India');
select * from life_care_BD;

alter table life_care_BD
add phone_number int(11);
select * from life_care_BD;

alter table life_care_BD
modify patient_address varchar (15);
select * from life_care_BD;

alter table life_care_BD
drop column patient_name;
select * from life_care_BD;

drop table life_care_BD;

  
