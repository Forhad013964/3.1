create database info_of_students;
use info_of_students;
create table info_students (
id int,
name varchar(20),
marks int,
dept varchar(10));

insert into info_students values
(1,'Rahim',85,'CSE'),
(2,'Karim',70,'EEE'),
(3,'Sakib',90,'CSE'),
(4,'Jamal',60,'BBA'),
(5,'Nabil',75,'EEE');

# count total number of rows
select count(*) as total_students
from info_students;

# calculate highest marks
select max(marks) as highest_marks
from info_students;

# calculate lowest marks
select min(marks) as lowest_marks
from info_students;

# calculate avarage marks
select avg(marks) as average_marks
from info_students;

# average using group by 
select dept, avg(marks) as average_mark
from info_students 
group by dept;

