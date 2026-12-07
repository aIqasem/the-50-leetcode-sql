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
6.1 : 
1978. Employees Whose Manager Left the Company
*/
IF OBJECT_ID('dbo.Employees', 'U') IS NULL
    CREATE TABLE dbo.Employees (employee_id INT, name VARCHAR(20), manager_id INT, salary INT);

TRUNCATE TABLE dbo.Employees;

INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (3, 'Mila', 9, 60301);
INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (12, 'Antonella', NULL, 31000);
INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (13, 'Emery', NULL, 67084);
INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (1, 'Kalel', 11, 21241);
INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (9, 'Mikaela', NULL, 50937);
INSERT INTO dbo.Employees (employee_id, name, manager_id, salary) VALUES (11, 'Joziah', 6, 28485);

select 
    e1.employee_id 
from 
    Employees e1 left join Employees e2
    on e1.manager_id = e2.employee_id
where 
    e1.salary < 30000
    and e2.employee_id is null
    and e1.manager_id is not null
order by employee_id

/*
there is a little trick here
we might think that we only need two conditions .. salary < something and e2.emp is null .. e2.emp null means the e1.manager .. is now missing .. is not at e2.emp
but applying only these two .. doesn't tell apart emps that their manager left .. and emps that never had a manager
so .. we only consider e1.manager id not being null so that that emp did have a manager .. and then its manager left
*/