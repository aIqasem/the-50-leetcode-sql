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
5.4 : 
180. Consecutive Numbers
*/
IF OBJECT_ID('dbo.Logs', 'U') IS NULL
    CREATE TABLE dbo.Logs (id INT, num INT);

TRUNCATE TABLE dbo.Logs;

INSERT INTO dbo.Logs (id, num) VALUES (1, 1);
INSERT INTO dbo.Logs (id, num) VALUES (2, 1);
INSERT INTO dbo.Logs (id, num) VALUES (3, 1);
INSERT INTO dbo.Logs (id, num) VALUES (4, 2);
INSERT INTO dbo.Logs (id, num) VALUES (5, 1);
INSERT INTO dbo.Logs (id, num) VALUES (6, 2);
INSERT INTO dbo.Logs (id, num) VALUES (7, 2);


select * from Logs;

select
    distinct num as ConsecutiveNums 
from (
    select 
        id,
        num,
        lead(num) over(order by id) as next_num,
        lag(num) over(order by id) as prev_num
    from Logs
) t
where num = next_num and next_num = prev_num
