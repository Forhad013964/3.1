create database employee;
use employee; 
CREATE TABLE employees ( 
employee_name VARCHAR(50) PRIMARY KEY, 
street VARCHAR(100), 
city VARCHAR(50) 
); 
INSERT INTO employees (employee_name, street, city) VALUES 
('Rahim', 'Dhanmondi', 'Dhaka'), 
('Karim', 'Gulshan', 'Dhaka'), 
('Sadia', 'Agrabad', 'Chittagong'), 
('Nusrat', 'Shaheb Bazar', 'Rajshahi'), 
('Tanvir', 'Zindabazar', 'Sylhet'); 
CREATE TABLE company ( 
company_name VARCHAR(50) PRIMARY KEY, 
city VARCHAR(50) 
); 
INSERT INTO company (company_name, city) VALUES 
('ABC Bank Ltd', 'Dhaka'), 
('Grameen Bank', 'Dhaka'), 
('Square Ltd', 'Dhaka'); 
CREATE TABLE works ( 
employee_name VARCHAR(50), 
company_name VARCHAR(50), 
salary INT, 
PRIMARY KEY (employee_name), 
FOREIGN KEY (employee_name) REFERENCES employees(employee_name), 
FOREIGN KEY (company_name) REFERENCES company(company_name) 
); 
INSERT INTO works (employee_name, company_name, salary) VALUES 
('Rahim', 'ABC Bank Ltd', 60000), 
('Karim', 'ABC Bank Ltd', 45000), 
('Sadia', 'Grameen Bank', 55000), 
('Nusrat', 'ABC Bank Ltd', 70000), 
('Tanvir', 'Square Ltd', 40000); 
CREATE TABLE manages ( 
employee_name VARCHAR(50), 
manager_name VARCHAR(50), 
PRIMARY KEY (employee_name), 
FOREIGN KEY (employee_name) REFERENCES employees(employee_name) 
); 
INSERT INTO manages (employee_name, manager_name) VALUES 
('Rahim', 'Karim'), 
('Sadia', 'Rahim'), 
('Nusrat', 'Karim'), 
('Tanvir', 'Rahim'); 
SELECT e.employee_name, e.city 
FROM employees e 
JOIN works w ON e.employee_name = w.employee_name 
WHERE w.company_name = 'ABC Bank Ltd'; 

SELECT e.employee_name, e.street, e.city 
FROM employees e 
JOIN works w ON e.employee_name = w.employee_name 
WHERE w.company_name = 'ABC Bank Ltd' 
AND w.salary > 50000; 

