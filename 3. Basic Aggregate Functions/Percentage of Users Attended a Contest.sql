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
3.4 : 
1633. Percentage of Users Attended a Contest
*/
IF OBJECT_ID('dbo.Users', 'U') IS NULL
    CREATE TABLE Users (user_id INT, user_name VARCHAR(20));

IF OBJECT_ID('dbo.Register', 'U') IS NULL
    CREATE TABLE Register (contest_id INT, user_id INT);

TRUNCATE TABLE Users;
INSERT INTO Users (user_id, user_name) VALUES
(6, 'Alice'),
(2, 'Bob'),
(7, 'Alex');

TRUNCATE TABLE Register;
INSERT INTO Register (contest_id, user_id) VALUES
(215, 6),
(209, 2),
(208, 2),
(210, 6),
(208, 6),
(209, 7),
(209, 6),
(215, 7),
(208, 7),
(210, 2),
(207, 2),
(210, 7);



select 
    contest_id,
    cast(count(r.[user_id]) * 1.0 / nullif((select count(*) from Users), 0) * 100 as decimal(10,2)) as percentage
from Register r
where 
    r.contest_id is not null
group by contest_id
order by percentage desc, contest_id asc;