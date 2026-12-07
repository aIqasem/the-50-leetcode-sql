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
5.2 : 
1789. Primary Department for Each Employee
*/
IF OBJECT_ID('dbo.Employee', 'U') IS NULL
    CREATE TABLE Employee (
        employee_id  INT,
        department_id INT,
        primary_flag CHAR(1) CHECK (primary_flag IN ('Y', 'N'))
    );

TRUNCATE TABLE Employee;
INSERT INTO Employee (employee_id, department_id, primary_flag) VALUES
(1, 1, 'N'),
(2, 1, 'Y'),
(2, 2, 'N'),
(3, 3, 'N'),
(4, 2, 'N'),
(4, 3, 'Y'),
(4, 4, 'N');

select * from Employee;

select employee_id, department_id
from (
    select
        employee_id,
        department_id,
        primary_flag,
        count(*) over (partition by employee_id) as cnt
    from Employee
) t
where primary_flag = 'Y' or cnt = 1;