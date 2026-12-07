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
4.1 : 
2356. Number of Unique Subjects Taught by Each Teacher
*/
IF OBJECT_ID('dbo.Teacher', 'U') IS NULL
    CREATE TABLE Teacher (
        teacher_id INT,
        subject_id INT,
        dept_id    INT
    );

TRUNCATE TABLE Teacher;
INSERT INTO Teacher (teacher_id, subject_id, dept_id) VALUES
(1, 2, 3),
(1, 2, 4),
(1, 3, 3),
(2, 1, 1),
(2, 2, 1),
(2, 3, 1),
(2, 4, 1);


select * from Teacher;

select 
    teacher_id,
    count(distinct subject_id) as cnt
from Teacher
group by teacher_id