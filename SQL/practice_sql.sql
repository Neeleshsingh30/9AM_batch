use red_and_white;

INSERT INTO courses(course_id,course_name) VALUES
(101,'python'),
(102,'data science'),
(103, 'Sql'),
(104, 'EDA');

SELECT * FROM courses;


SELECT * FROM students;


INSERT INTO students(student_id,student_name, course_id) VALUES
(5,'Rahul',102);
(2, 'ram',104),
(3,'kamal',102),
(4,'raja',104);


#left join
select s.student_id,s.student_name,s.course_id,c.course_name
from students s
left join courses c
on s.course_id = c.course_id;

#inner join
select s.student_id,s.student_name,s.course_id,c.course_name
from students s
inner join courses c
on s.course_id = c.course_id;

#right join
select s.student_id,s.student_name,s.course_id,c.course_id,c.course_name
from students s
RIGHT join courses c
on s.course_id = c.course_id;



#full outer join 
select s.student_id,s.student_name,s.course_id,c.course_id,c.course_name
from students s
full outer join courses c
on s.course_id = c.course_id;

select * from students_data
where marks < (select avg(marks) from students_data);

select * from students_data;

select avg(marks) from students_data;


select student_name, marks, city from students_data
where city in (select city from students_data where marks BETWEEN 85 and 95 );

select * from students_data;

select student_name,city from students_data where city = "surat";

select marks from students_data where marks > 90;


insert into students_data(student_id, student_name,age,city,marks,mo_no) VALUES
(12,"yash",18,"anand",80,1212145120);


SELECT UPPER(student_name) FROM Students;


SELECT LOWER(student_name) FROM Students;


SELECT CONCAT(student_name, ' - ', city) FROM Students_data;

SELECT LENGTH(student_name) FROM Students;



SELECT SUBSTRING(student_name, 1, 5) FROM Students;

SELECT CURRENT_DATE();

SELECT CURRENT_TIME();

SELECT CURRENT_TIMESTAMP();

SELECT YEAR('2026-12-01');

SELECT MONTH('2026-12-01');

SELECT DAY('2026-12-01');

SELECT DATE_ADD('2026-12-01', INTERVAL 7 DAY);

SELECT DATE_SUB('2026-12-01', INTERVAL 7 DAY);


SELECT DATEDIFF('2026-12-31', '2026-12-01');

SELECT student_name, marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Good'
        WHEN marks >= 50 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS performance
FROM Students_data;



SELECT student_name, IF(marks >= 40, 'Pass', 'Fail') AS result
FROM students_data;

SELECT student_name, COALESCE(city, 'Unknown') AS city
FROM students_data;


CREATE VIEW Top_Students AS
SELECT * FROM students_data WHERE marks >= 85;


SELECT * FROM Top_Students;

#upper case
select UPPER(Student_name) from students_data;

select lower(Student_name) from students_data;

SELECT CONCAT(student_name, '  ', age) FROM students_data;


select * from students_data;

#length of value in perticuler row
SELECT LENGTH(student_name) FROM students_data;


SELECT SUBSTRING(student_name, 1, 5) FROM students_data;


SELECT TRIM(' SQL ');
SELECT LENGTH('SQL');

SELECT LTRIM(' SQL ');

SELECT RTRIM(' SQL ');


SELECT CURRENT_DATE();
SELECT CURRENT_TIME();

SELECT CURRENT_TIMESTAMP;

SELECT YEAR('2026-12-01');

SELECT MONTH('2026-12-01');

SELECT DAY('2026-12-01');

SELECT DATE_ADD('2026-12-30', INTERVAL 5 DAY);

SELECT DATE_SUB('2026-12-01', INTERVAL 3 DAY);

SELECT DATEDIFF('2026-12-20', '2026-12-01');


SELECT student_name, marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Good'
        WHEN marks >= 60 THEN 'average'
        ELSE 'Needs Improvement'
    END AS performance
FROM students_data;

