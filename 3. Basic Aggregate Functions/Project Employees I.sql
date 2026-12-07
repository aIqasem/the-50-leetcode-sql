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
3.3 : 
1075. Project Employees I
*/
IF OBJECT_ID('dbo.Project', 'U') IS NULL
    CREATE TABLE Project (project_id INT, employee_id INT);

IF OBJECT_ID('dbo.Employee', 'U') IS NULL
    CREATE TABLE Employee (employee_id INT, name VARCHAR(10), experience_years INT);

TRUNCATE TABLE Project;
INSERT INTO Project (project_id, employee_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 4);

TRUNCATE TABLE Employee;
INSERT INTO Employee (employee_id, name, experience_years) VALUES
(1, 'Khaled', 3),
(2, 'Ali', 2),
(3, 'John', 1),
(4, 'Doe', 2);


select * from Project;

select * from Employee;

select 
    p.project_id,
    cast(
        avg(e.experience_years * 1.0)
        as decimal(10, 2)
    ) as average_years
from Project p left join Employee e on p.employee_id = e.employee_id
group by p.project_id