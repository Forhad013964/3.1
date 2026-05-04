CREATE DATABASE test2; 
USE test2; 
CREATE TABLE classroom ( 
building VARCHAR(50), 
room_number VARCHAR(10), 
capacity INT, 
PRIMARY KEY (building, room_number) 
); 
CREATE TABLE department ( 
dept_name VARCHAR(50) PRIMARY KEY, 
building VARCHAR(50), 
budget DECIMAL(10,2) 
); 
CREATE TABLE student ( 
ID INT PRIMARY KEY, 
name VARCHAR(50), 
dept_name VARCHAR(50), 
tot_cred INT, 
FOREIGN KEY (dept_name) REFERENCES department(dept_name) 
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
CREATE TABLE takes ( 
ID INT, 
course_id VARCHAR(10), 
sec_id VARCHAR(10), 
semester VARCHAR(10), 
year INT, 
grade VARCHAR(2), 
PRIMARY KEY (ID, course_id, sec_id, semester, year), 
FOREIGN KEY (ID) REFERENCES student(ID), 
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
INSERT INTO student VALUES 
(1, 'Ayesha', 'Physics', 30), 
(2, 'Nusrat', 'CSE', 40), 
(3, 'Tania', 'Math', 20), 
(4, 'Riya', 'Physics', 10); 
INSERT INTO course VALUES 
('PHY101', 'Mechanics', 'Physics', 3), 
('CSE101', 'Programming', 'CSE', 3), 
('MAT101', 'Algebra', 'Math', 3); 
INSERT INTO section VALUES 
('PHY101', '1', 'Fall', 2017, 'Watson'), 
('CSE101', '1', 'Fall', 2017, 'Wazed'), 
('MAT101', '1', 'Spring', 2018, 'Main'); 
INSERT INTO takes VALUES 
(1, 'PHY101', '1', 'Fall', 2017, 'A'), 
(2, 'CSE101', '1', 'Fall', 2017, 'B'); 
INSERT INTO teaches VALUES 
(101, 'PHY101', '1', 'Fall', 2017), 
(102, 'CSE101', '1', 'Fall', 2017); 
SELECT dept_name, COUNT(*) AS num_instructors 
FROM instructor 
GROUP BY dept_name; 
SELECT dept_name 
FROM department 
WHERE building LIKE 'Waz%'; 
SELECT dept_name 
FROM instructor 
GROUP BY dept_name 
HAVING AVG(salary) > 42000; 
SELECT * 
FROM instructor 
ORDER BY salary ASC; 
DELETE FROM instructor 
WHERE salary BETWEEN 13000 AND 15000; 
SELECT s.name, c.title 
FROM student s 
JOIN takes t ON s.ID = t.ID 
JOIN course c ON t.course_id = c.course_id; 
SELECT name 
FROM student 
WHERE ID NOT IN (SELECT ID FROM takes); 
CREATE VIEW physics_fall_2017 AS 
SELECT c.course_id, c.title, s.sec_id 
FROM course c 
JOIN section s ON c.course_id = s.course_id 
WHERE c.dept_name = 'Physics' 
AND s.semester = 'Fall' 
AND s.year = 2017 
AND s.building = 'Watson'; 
SELECT * FROM physics_fall_2017; 