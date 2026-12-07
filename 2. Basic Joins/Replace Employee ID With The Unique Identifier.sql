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
2.1 : 
1378. Replace Employee ID With The Unique Identifier
*/
IF OBJECT_ID('dbo.Employees', 'U') IS NULL
    CREATE TABLE Employees (
        id   INT,
        name VARCHAR(20)
    );

IF OBJECT_ID('dbo.EmployeeUNI', 'U') IS NULL
    CREATE TABLE EmployeeUNI (
        id        INT,
        unique_id INT
    );

TRUNCATE TABLE Employees;
INSERT INTO Employees (id, name) VALUES
(1,  'Alice'),
(7,  'Bob'),
(11, 'Meir'),
(90, 'Winston'),
(3,  'Jonathan');

TRUNCATE TABLE EmployeeUNI;
INSERT INTO EmployeeUNI (id, unique_id) VALUES
(3,  1),
(11, 2),
(90, 3);


select 
    unique_id, 
    name
from Employees left join EmployeeUNI
on Employees.id = EmployeeUNI.id