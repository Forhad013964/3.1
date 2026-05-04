create database join_operation;
use join_operation;
CREATE TABLE Students (
    ID INT,
    Name VARCHAR(20),
    DeptID INT
);
CREATE TABLE Department (
    DeptID INT,
    DeptName VARCHAR(20)
);
INSERT INTO Students VALUES
(1,'Rahim',10),
(2,'Karim',20),
(3,'Sakib',30);

INSERT INTO Department VALUES
(10,'CSE'),
(20,'EEE'),
(40,'BBA');

select * from Students 
cross join Department;

SELECT * 
FROM Students
NATURAL JOIN Department;

select  Students.id,Students.name,Students.DeptID,Department.DeptName
from Students left join Department 
on Students.DeptID=Department.DeptID;

select  Students.id,Students.name,Students.DeptID,Department.DeptName
from Students right join Department 
on Students.DeptID=Department.DeptID;

select  Students.id,Students.name,Students.DeptID,Department.DeptName
from Students left join Department 
on Students.DeptID=Department.DeptID
union
select  Students.id,Students.name,Students.DeptID,Department.DeptName
from Students right join Department 
on Students.DeptID=Department.DeptID;
