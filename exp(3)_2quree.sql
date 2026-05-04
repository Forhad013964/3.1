create database employee_database; 
use employee_database; 
create table employee( 
employee_name varchar(50) primary key, 
street varchar(50), 
city varchar(50) 
); 
create table works( 
employee_name varchar(50), 
company_name varchar(50), 
salary int, 
primary key(employee_name), 
foreign key(employee_name) references 
employee(employee_name) 
); 
create table company( 
company_name varchar(50) primary key, 
city varchar(50) 
); 
create table manages( 
employee_name varchar(50), 
manager_name varchar(50), 
primary key(employee_name), 
foreign key(employee_name) references 
employee(employee_name) 
); 
insert into employee values 
('Porosh' ,'Street1','Rajshahi'), 
('Emon','Street2','Dhaka'), 
('Antu','Street3','Khulna'), 
('Efad','Street4','Rajshahi'), 
('Rafiz','Street5','Dhaka'), 
('Sakib','Street6','Dhaka'), 
('Nafis','Street7','Khulna'); 
insert into company values 
('First bank corporation','Dhaka'), 
('Sonali bank','Rajshahi'), 
('Rupali bank','Khulna'); 
insert into works values 
('Porosh','First bank corporation',50000), 
('Emon','First bank corporation',60000), 
('Antu','First bank corporation',55000), 
('Efad','Rupali bank',70000), 
('Rafiz','Rupali bank',65000), 
('Sakib','Sonali bank',40000), 
('Nafis','Sonali bank',45000); 
insert into manages values 
('Porosh','Emon'), 
('Emon','Antu'), 
('Antu','Efad'), 
('Efad','Rafiz'), 
('Rafiz','Sakib'), 
('Sakib','Nafis'), 
('Nafis','Porosh');

select company_name from works 
group by company_name 
order by count(employee_name) desc limit 1;

select company_name from works group by company_name 
having avg(salary)>(select avg(salary) from works where company_name="First bank corporation");

SELECT company_name, COUNT(employee_name) AS total_employee
FROM works
GROUP BY company_name
ORDER BY total_employee DESC
LIMIT 1;