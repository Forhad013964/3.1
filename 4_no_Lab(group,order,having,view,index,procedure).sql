create database Student_details_information;
use Student_details_information;
CREATE TABLE Students_information_details (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept VARCHAR(20),
    marks INT
);
INSERT INTO Students_information_details VALUES
(1, 'Rahim', 'CSE', 80),
(2, 'Karim', 'CSE', 70),
(3, 'Sumi', 'EEE', 90),
(4, 'Joya', 'EEE', 85),
(5, 'Nila', 'BBA', 60);

select dept,AVG(marks) as avg_marks
from Students_information_details 
group by dept;

select dept,AVG(marks) as avg_marks
from Students_information_details 
group by dept
having avg_marks>60;

select * from Students_information_details
order by marks asc;

select * from Students_information_details
order by marks desc;

create view cse_students as
select id,name,marks
from Students_information_details
where dept='CSE';
select * from cse_students;

create index idx_name
on Students_information_details(name);
select * from Students_information_details
where name='Rahim';

show tables;
DELIMITER //

CREATE PROCEDURE GetAllStudents()
BEGIN
    SELECT * FROM Students_information_details;
END //

DELIMITER ;
call GetAllStudents(); 

DELIMITER //

CREATE PROCEDURE GetStudentByDept(IN d VARCHAR(20))
BEGIN
    SELECT * FROM Students_information_details
    WHERE dept = d;
END //

DELIMITER ;
call GetStudentByDept('CSE');
