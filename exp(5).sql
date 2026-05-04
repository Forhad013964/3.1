create database test5;
use test5;
CREATE TABLE department ( 
dept_name VARCHAR(50) PRIMARY KEY, 
building VARCHAR(50), 
budget DECIMAL(10,2) 
); 

CREATE TABLE instructor ( 
ID INT PRIMARY KEY, 
name VARCHAR(50), 
dept_name VARCHAR(50), 
salary DECIMAL(10,2), 
FOREIGN KEY (dept_name) REFERENCES department(dept_name) 
);

CREATE TABLE course ( 
course_id VARCHAR(10) PRIMARY KEY, 
title VARCHAR(100), 
dept_name VARCHAR(50), 
credits INT, 
FOREIGN KEY (dept_name) REFERENCES department(dept_name) 
); 

CREATE TABLE section ( 
course_id VARCHAR(10), 
sec_id VARCHAR(10), 
semester VARCHAR(10), 
year INT, 
building VARCHAR(50), 
PRIMARY KEY (course_id, sec_id, semester, year), 
FOREIGN KEY (course_id) REFERENCES course(course_id) 
); 

CREATE TABLE teaches ( 
ID INT, 
course_id VARCHAR(10), 
sec_id VARCHAR(10), 
semester VARCHAR(10), 
year INT, 
PRIMARY KEY (ID, course_id, sec_id, semester, year), 
FOREIGN KEY (ID) REFERENCES instructor(ID), 
FOREIGN KEY (course_id) REFERENCES course(course_id) 
);

INSERT INTO department VALUES 
('Physics', 'Watson', 90000), 
('CSE', 'Wazed', 100000), 
('Math', 'Main', 80000);

INSERT INTO instructor VALUES 
(101, 'Rahim', 'Physics', 50000), 
(102, 'Karim', 'CSE', 45000), 
(103, 'Jamal', 'Physics', 30000), 
(104, 'Salam', 'Math', 20000); 

INSERT INTO course VALUES 
('PHY101', 'Mechanics', 'Physics', 3), 
('CSE101', 'Programming', 'CSE', 3), 
('MAT101', 'Algebra', 'Math', 3); 

INSERT INTO section VALUES 
('PHY101', '1', 'Fall', 2017, 'Watson'), 
('CSE101', '1', 'Fall', 2017, 'Wazed'), 
('MAT101', '1', 'Spring', 2018, 'Main'); 

INSERT INTO teaches VALUES 
(101, 'PHY101', '1', 'Fall', 2017), 
(102, 'CSE101', '1', 'Fall', 2017); 

select * from instructor where salary>90000;

select course_id from teaches where semester="Fall" and year=2017 
and course_id in 
(select course_id from teaches where semster="Spring" and year=2018); 

SELECT i1.ID, i1.name
FROM instructor i1
WHERE i1.salary > (
    SELECT salary
    FROM instructor
    WHERE ID = 12121
);

SELECT DISTINCT i.name
FROM instructor i
JOIN teaches t ON i.ID = t.ID;

SELECT name
FROM instructor
WHERE dept_name <> 'Physics';