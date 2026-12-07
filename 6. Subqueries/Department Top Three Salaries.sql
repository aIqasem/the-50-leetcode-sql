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
6.7 : 
185. Department Top Three Salaries
*/
IF OBJECT_ID('dbo.Employee', 'U') IS NULL
    CREATE TABLE dbo.Employee (id INT, name VARCHAR(255), salary INT, departmentId INT);

IF OBJECT_ID('dbo.Department', 'U') IS NULL
    CREATE TABLE dbo.Department (id INT, name VARCHAR(255));

TRUNCATE TABLE dbo.Employee;

INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (1, 'Joe', 85000, 1);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (2, 'Henry', 80000, 2);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (3, 'Sam', 60000, 2);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (4, 'Max', 90000, 1);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (5, 'Janet', 69000, 1);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (6, 'Randy', 85000, 1);
INSERT INTO dbo.Employee (id, name, salary, departmentId) VALUES (7, 'Will', 70000, 1);

TRUNCATE TABLE dbo.Department;

INSERT INTO dbo.Department (id, name) VALUES (1, 'IT');
INSERT INTO dbo.Department (id, name) VALUES (2, 'Sales');


select * from Employee;

select * from Department;

select 
    Department,
    Employee,
    salary
from (
    select 
        d.name as Department ,
        e.name as Employee ,
        e.salary,
        dense_rank() over(partition by d.name order by e.salary desc) as rn
    from Department d join Employee e
    on d.id = e.departmentId
) t
where rn <= 3


