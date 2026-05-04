create database hospital_patients;
use hospital_patients;
show databases;

create table patients (
patient_id int primary key ,
name varchar(20),
disease_name varchar(10),
age int);

insert into patients
value
(101,'Avi','fever',23),
(102,'Prapty','typhoid',22),
(103,'Shrabanti','Pneumonia',24),
(104,'Sujit','Covid 19',25);
select * from patients;
update patients
set disease_name='Stroke'
where patient_id=103;
select * from patients;

delete from patients
where patient_id=102;
select * from patients;