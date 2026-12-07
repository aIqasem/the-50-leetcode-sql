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
2.6 : 
577. Employee Bonus
*/
IF OBJECT_ID('dbo.Employee', 'U') IS NULL
    CREATE TABLE Employee (
        empId      INT,
        name       VARCHAR(255),
        supervisor INT,
        salary     INT
    );

IF OBJECT_ID('dbo.Bonus', 'U') IS NULL
    CREATE TABLE Bonus (
        empId INT,
        bonus INT
    );

TRUNCATE TABLE Employee;
INSERT INTO Employee (empId, name, supervisor, salary) VALUES
(3, 'Brad',   NULL, 4000),
(1, 'John',   3,    1000),
(2, 'Dan',    3,    2000),
(4, 'Thomas', 3,    4000);

TRUNCATE TABLE Bonus;
INSERT INTO Bonus (empId, bonus) VALUES
(2, 500),
(4, 2000);


select 
    e.name,
    b.bonus
from Employee e left join Bonus b
on e.empId = b.empId
where b.bonus < 1000 or b.bonus is null