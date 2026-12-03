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


delete from students_data
where student_name = "yash";


select * from students_data;

select * from students_data;