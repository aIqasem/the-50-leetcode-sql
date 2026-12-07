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
570. Managers with at Least 5 Direct Reports
*/
IF OBJECT_ID('dbo.Employee', 'U') IS NULL
    CREATE TABLE Employee (id INT, name VARCHAR(255), department VARCHAR(255), managerId INT);

TRUNCATE TABLE Employee;
INSERT INTO Employee (id, name, department, managerId) VALUES
(101, 'John', 'A', NULL),
(102, 'Dan', 'A', 101),
(103, 'James', 'A', 101),
(104, 'Amy', 'A', 101),
(105, 'Anne', 'A', 101),
(106, 'Ron', 'B', 101);

select * from Employee

select 
    e1.name
from Employee e1 join Employee e2 on e1.id = e2.managerId
group by e1.id, e1.name
having count(*) >= 5



with get_managers as (
    select 
        e.managerId
    from Employee e
    group by e.managerId
    having count(*) >= 5
)
select 
    e.name
from Employee e join get_managers gm on e.id = gm.managerId