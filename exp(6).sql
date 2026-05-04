create database test6;
use test6;
create table employee(
person_name varchar(10),
street varchar(20),
city varchar(15));

create table works(
person_name varchar(10),
company_name varchar(20),
salary int);

create table company(
company_name varchar(20),
city varchar(15));

insert into employee values
('Prapty','street1','Pabna'),
('Avishek','street2','Bogura'),
('Sujit','street3','Pabna'),
('Rahim','street4','Natore');

insert into works values
('Prapty','Square',95000),
('Avishek','Beximco',150000),
('Sujit','Acme',60000),
('Rahim','Pran',50000);

insert into company values
('Square','Pabna'),
('Beximco','Bogura'),
('Acme','Pabna'),
('Pran','Dhaka');

select person_name from employee where city='Pabna';

select e.person_name,e.city
from employee e 
join works w 
on e.person_name=w.person_name
where e.city='Pabna' and w.salary>100000;

select person_name,company_name from works 
where salary between 90000 and 100000;

select person_name,city from employee 
where city='Pabna' or city='Natore';


select person_name from works 
where salary > (select salary from works where person_name='Rahim');


