CREATE DATABASE IF NOT EXISTS solve_problem;
USE solve_problem;
show databases;
-- ================= CLASSROOM =================
CREATE TABLE classroom (
    building VARCHAR(10),
    room_number VARCHAR(10),
    capacity INT,
    PRIMARY KEY (building, room_number)
);

-- ================= DEPARTMENT =================
CREATE TABLE department (
    dept_name VARCHAR(30),
    building VARCHAR(20),
    budget DECIMAL(8,2),
    PRIMARY KEY (dept_name)
);

-- ================= COURSE =================
CREATE TABLE course (
    course_id VARCHAR(10),
    title VARCHAR(50),
    dept_name VARCHAR(30),
    credit INT,
    PRIMARY KEY (course_id),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

-- ================= SECTION =================
CREATE TABLE section (
    course_id VARCHAR(10),
    section_id VARCHAR(10),
    semester VARCHAR(10),
    year YEAR,
    building VARCHAR(10),
    PRIMARY KEY (course_id, section_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id),
    FOREIGN KEY (building) REFERENCES classroom(building)
);

-- ================= INSTRUCTOR =================
CREATE TABLE instructor (
    id INT,
    name VARCHAR(30),
    dept_name VARCHAR(30),
    salary INT,
    PRIMARY KEY (id),
    FOREIGN KEY (dept_name) REFERENCES department(dept_name)
);

-- ================= TEACHES =================
CREATE TABLE teaches (
    id INT,
    course_id VARCHAR(10),
    sec_id VARCHAR(10),
    semester VARCHAR(10),
    year YEAR,
    PRIMARY KEY (id, course_id, sec_id, semester, year),
    FOREIGN KEY (id) REFERENCES instructor(id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

-- ================= CLASSROOM DATA =================
INSERT INTO classroom VALUES 
('Watson', '101', 50),
('Watson', '202', 30),
('LeMoyne', '101', 40),
('Painter', '301', 60),
('Taylor', '101', 35);

-- ================= DEPARTMENT DATA =================
INSERT INTO department VALUES
('Computer Science', 'Watson', 500000),
('Physics', 'LeMoyne', 300000),
('Music', 'Watson', 200000),
('Biology', 'Painter', 400000),
('Mathematics', 'Taylor', 350000);

-- ================= COURSE DATA =================
INSERT INTO course VALUES
('CS101', 'Intro to CS', 'Computer Science', 3),
('CS201', 'Data Structures', 'Computer Science', 3),
('PH101', 'Intro Physics', 'Physics', 3),
('MU101', 'Music Basics', 'Music', 2),
('BIO101', 'Intro Biology', 'Biology', 3),
('MA101', 'Calculus I', 'Mathematics', 4),
('MA201', 'Linear Algebra', 'Mathematics', 3);

-- ================= SECTION DATA =================
INSERT INTO section VALUES
('CS101', '1', 'Fall', 2017, 'Watson'),
('CS101', '2', 'Spring', 2018, 'Watson'),
('CS201', '1', 'Fall', 2017, 'Watson'),
('PH101', '1', 'Fall', 2017, 'LeMoyne'),
('PH101', '2', 'Spring', 2018, 'LeMoyne'),
('MU101', '1', 'Spring', 2018, 'Watson'),
('BIO101', '1', 'Fall', 2016, 'Painter'),
('MA101', '1', 'Fall', 2017, 'Taylor'),
('MA201', '1', 'Spring', 2018, 'Taylor');

-- ================= INSTRUCTOR DATA =================
INSERT INTO instructor VALUES
(101, 'Alice', 'Computer Science', 95000),
(102, 'Bob', 'Physics', 82000),
(103, 'Charlie', 'Computer Science', 99000),
(104, 'Diana', 'Music', 40000),
(105, 'Eve', 'Biology', 45000),
(106, 'Frank', 'Physics', 91000),
(107, 'Grace', 'Mathematics', 43000),
(108, 'Henry', 'Mathematics', 38000),
(109, 'Ivy', 'Computer Science', 92000),
(110, 'Jack', 'Biology', 41000);

-- ================= TEACHES DATA =================
INSERT INTO teaches VALUES
(101, 'CS101', '1', 'Fall', 2017),
(103, 'CS101', '2', 'Spring', 2018),
(109, 'CS201', '1', 'Fall', 2017),
(102, 'PH101', '1', 'Fall', 2017),
(106, 'PH101', '2', 'Spring', 2018),
(104, 'MU101', '1', 'Spring', 2018),
(105, 'BIO101', '1', 'Fall', 2016),
(107, 'MA101', '1', 'Fall', 2017),
(107, 'MA201', '1', 'Spring', 2018);

-- ================= QUERIES =================

-- 1. Distinct departments
SELECT DISTINCT dept_name AS "Department Name"
FROM instructor;

-- 2. Instructor + Department + Building
SELECT 
    i.name AS "Instructor Name",
    i.dept_name AS "Department Name",
    d.building AS "Dept Building"
FROM instructor i
JOIN department d ON i.dept_name = d.dept_name;

-- 3. Departments in Watson building
SELECT dept_name AS "Department Name"
FROM department
WHERE building LIKE '%Watson%';

-- 4. Instructor salary order
SELECT 
    id,
    name AS "Instructor Name",
    salary AS "Salary"
FROM instructor
ORDER BY salary DESC;

-- 5. Salary range
SELECT 
    name AS "Instructor Name",
    salary AS "Salary"
FROM instructor
WHERE salary BETWEEN 90000 AND 100000;

-- 6. Courses in Fall 2017 or Spring 2018
SELECT DISTINCT course_id AS "Course ID"
FROM section
WHERE (semester = 'Fall' AND year = 2017)
   OR (semester = 'Spring' AND year = 2018);

-- 7. Avg salary (Computer Science)
SELECT 
    dept_name AS "Department",
    AVG(salary) AS "Average Salary"
FROM instructor
WHERE dept_name = 'Computer Science'
GROUP BY dept_name;

-- 8. Avg salary by department
SELECT 
    dept_name AS "Department Name",
    AVG(salary) AS "Average Salary"
FROM instructor
GROUP BY dept_name
HAVING AVG(salary) > 42000
ORDER BY AVG(salary) DESC;

SELECT * FROM instructor;
SELECT DATABASE();