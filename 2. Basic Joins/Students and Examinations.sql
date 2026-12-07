/*
Drop and create the leetcode practice database
*/
USE master;
GO
ALTER DATABASE leetcode SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE IF EXISTS leetcode;
GO
CREATE DATABASE leetcode;
GO
USE leetcode;
GO

/*
prepare the question
2.7 : 
1280. Students and Examinations
*/
IF OBJECT_ID('dbo.Students', 'U') IS NULL
    CREATE TABLE Students (student_id INT, student_name VARCHAR(20));

IF OBJECT_ID('dbo.Subjects', 'U') IS NULL
    CREATE TABLE Subjects (subject_name VARCHAR(20));

IF OBJECT_ID('dbo.Examinations', 'U') IS NULL
    CREATE TABLE Examinations (student_id INT, subject_name VARCHAR(20));

TRUNCATE TABLE Students;
INSERT INTO Students (student_id, student_name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(13, 'John'),
(6, 'Alex');

TRUNCATE TABLE Subjects;
INSERT INTO Subjects (subject_name) VALUES
('Math'),
('Physics'),
('Programming');

TRUNCATE TABLE Examinations;
INSERT INTO Examinations (student_id, subject_name) VALUES
(1, 'Math'),
(1, 'Physics'),
(1, 'Programming'),
(2, 'Programming'),
(1, 'Physics'),
(1, 'Math'),
(13, 'Math'),
(13, 'Programming'),
(13, 'Physics'),
(2, 'Math'),
(1, 'Math');



select * from students
select * from subjects
select * from examinations

select 
    s.student_id,
    s.student_name,
    e.subject_name,
    count(*) as exam_count
from students s join examinations e
on s.student_id = e.student_id
group by s.student_id, s.student_name, e.subject_name
order by s.student_id, e.subject_name



select 
    s.student_id,
    s.student_name,
    sub.subject_name,
    count(e.subject_name) as exam_count
from students s cross join subjects sub
left join examinations e
on s.student_id = e.student_id and sub.subject_name = e.subject_name
group by s.student_id, s.student_name, sub.subject_name
order by s.student_id, sub.subject_name