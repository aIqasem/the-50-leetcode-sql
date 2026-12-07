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
7.4 : 
176. Second Highest Salary
*/
IF OBJECT_ID('dbo.Employee', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employee (
        id     int,
        salary int
    );
END;

TRUNCATE TABLE dbo.Employee;

INSERT INTO dbo.Employee (id, salary) VALUES (1, 100);
INSERT INTO dbo.Employee (id, salary) VALUES (2, 200);
INSERT INTO dbo.Employee (id, salary) VALUES (3, 300);

select * from Employee;


select
    max(salary) as SecondHighestSalary
from Employee e
where e.salary < (select max(salary) from Employee)

select (
    select top 1
        lead(e.salary) over(order by salary desc) 
    from (select distinct salary from Employee) e
    order by salary desc
) as SecondHighestSalary
