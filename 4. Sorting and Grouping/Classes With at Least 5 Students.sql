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
4.4 : 
596. Classes With at Least 5 Students
*/
IF OBJECT_ID('dbo.Courses', 'U') IS NULL
    CREATE TABLE Courses (
        student VARCHAR(255),
        class   VARCHAR(255)
    );

TRUNCATE TABLE Courses;
INSERT INTO Courses (student, class) VALUES
('A', 'Math'),
('B', 'English'),
('C', 'Math'),
('D', 'Biology'),
('E', 'Math'),
('F', 'Computer'),
('G', 'Math'),
('H', 'Math'),
('I', 'Math');

select * from Courses;

select
    class
from 
    Courses
group by class
having count(student) >= 5