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
5.1 : 
1731. The Number of Employees Which Report to Each Employee
*/
IF OBJECT_ID('dbo.Employees', 'U') IS NULL
    CREATE TABLE Employees (
        employee_id INT,
        name        VARCHAR(20),
        reports_to  INT,
        age         INT
    );

TRUNCATE TABLE Employees;
INSERT INTO Employees (employee_id, name, reports_to, age) VALUES
(9, 'Hercy',   NULL, 43),
(6, 'Alice',   9,    41),
(4, 'Bob',     9,    36),
(2, 'Winston', NULL, 37);

select * from Employees;

select
    m.employee_id,
    m.name,
    count(*) as reports_count,
    cast(avg(e.age*1.0) as decimal(10,0)) as average_age 
from Employees m join Employees e
on m.employee_id = e.reports_to
group by m.employee_id, m.name
order by m.employee_id
