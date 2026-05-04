create database result;
use result;
show databases;

create table resultBD 
( student_id int primary key,
  student_name varchar(20),
  avg_marks int(3),
  grade varchar(5)
);
insert into resultBD 
value 
(1000,'Raj', 85,'A+'),
(1001,'Fatema',79,'A'),
(1002,'Saikat',88,'A+'),
(1003,'Ritu',65,'B'),
(1004,'Yasir',70,'A-');

select * from resultBD;
select student_name from resultBD;
select * from resultBD
where avg_marks >=80;

select * from resultBD
where avg_marks>80 and grade='A+';