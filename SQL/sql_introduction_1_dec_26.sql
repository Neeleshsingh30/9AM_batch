CREATE DATABASE red_and_white;

show DATABASES;

USE red_and_white;

CREATE TABLE students_data (
    student_id int  PRIMARY KEY,
    name VARCHAR(30),
    age INT,
    city VARCHAR(20),
    marks DECIMAL(5,2)
);

INSERT INTO students_data(student_id,student_name,age,city,marks,mo_no) VALUES (1,"yash",25,"surat",93.50,7773336660);

SELECT * from students;

select name,age from students;

INSERT INTO students(student_id,name,age,city,marks) VALUES 
(2,"raja",22,"baroda",97.50),
(3, "sanju", 20, "rajkot",50);

SELECT * from students;


select name, city from students where age = 20;

SELECT * from students ORDER BY age DESC LIMIT 2  OFFSET 1;
use red_and_white;
ALTER table students_data add mo_no int;
ALTER TABLE Students ADD email VARCHAR(100);



select * from students_data;





alter table students MODIFY age SMALLINT;

alter table students rename students_data;


select  * from students_data;

alter table students_data RENAME column name to student_name;

DELETE from students_data
where student_name = "sanju";

drop TABLE students_data;


select * from students_data;


insert into students_data (student_id,student_name,age,city,marks,mo_no) values (2,"raja",25,"baroda",91,1234567890);

INSERT INTO students_data(student_id,student_name,age,city,marks,mo_no) VALUES (3,"yash",25,"surat",93.50,1234567890);


insert into students_data(student_id, student_name, age, city, marks, mo_no) values (8,"neel",35,"varacha",65,null);

delete from students_data
where student_name = "yash";


select * from students_data;



use red_and_white;


insert into students_data(student_id, student_name, age, city, marks, mo_no)
values 
(9,"rajk",3,"althan",85,1011111111),
(10,"hir",70,"surat",75,0101010101),
(11,"arav",20,"anand",84,1212121412);




select * from students_data where city = "surat";

select * from students_data where city in("surat","anand");

select * from students_data where city not in("surat","anand");


select * from students_data where student_name like  '___i%';

select student_name from students_data where mo_no is null;

select * from students_data where mo_no is not null;


UPDATE Students_data
SET student_name = "arpit shukla"
WHERE student_id = 6;


select * from students_data;


UPDATE Students_data
SET city = 'Mumbai', marks = 88
WHERE student_id = 5;


delete from students_data
where student_id = 4;



use red_and_white;


select * from students_data;



#aggregate function

select min(age) from students_data;

select sum(marks) from students_data;



select AVG(marks) from students_data;


select COUNT(marks) from students_data;

select city, COUNT(*) from students_data;


select max(marks) from students_data;

select city, count(student_name) from students_data group by city; 


select city, max(marks) as max_marks_city
from students_data
group by city;

#
select city, min(marks) as max_marks_city
from students_data
where age >= 1
group by city
having  COUNT(city) >1;



select city, sum(marks) as max_marks_city
from students_data
group by city;

group by city;

select city, AVG(marks) as max_marks_city
from students_data
group by city;

select city, COUNT(*) as max_student_count
from students_data
group by city;


select city, COUNT(*) as max_student_count
from students_data
group by city;


use red_and_white;

select * from students_data;


create table students 
(student_id int primary key,
student_name varchar(20),
course_id int);

select * from students;
select * from courses;


create table courses(
    course_id int PRIMARY KEY,
    course_name varchar(15)
);


insert into Students values (1,"rahul",)


insert into courses values
(101,'python'),
(102,'c++'),
(103,'sql'),
(104,'EDA');



INSERT INTO courses values(course_id,course_name) values (101,'python'),
(102,'data science'),
(103, 'Sql'),
(104, 'EDA');