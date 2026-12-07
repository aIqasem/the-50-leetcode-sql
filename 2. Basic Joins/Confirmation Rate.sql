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
2.9 : 
1934. Confirmation Rate
*/
IF OBJECT_ID('dbo.Signups', 'U') IS NULL
    CREATE TABLE Signups (user_id INT, time_stamp DATETIME);

IF OBJECT_ID('dbo.Confirmations', 'U') IS NULL
    CREATE TABLE Confirmations (
        user_id INT,
        time_stamp DATETIME,
        action VARCHAR(10) CHECK (action IN ('confirmed', 'timeout'))
    );

TRUNCATE TABLE Signups;
INSERT INTO Signups (user_id, time_stamp) VALUES
(3, '2020-03-21 10:16:13'),
(7, '2020-01-04 13:57:59'),
(2, '2020-07-29 23:09:44'),
(6, '2020-12-09 10:39:37');

TRUNCATE TABLE Confirmations;
INSERT INTO Confirmations (user_id, time_stamp, action) VALUES
(3, '2021-01-06 03:30:46', 'timeout'),
(3, '2021-07-14 14:00:00', 'timeout'),
(7, '2021-06-12 11:57:29', 'confirmed'),
(7, '2021-06-13 12:58:28', 'confirmed'),
(7, '2021-06-14 13:59:27', 'confirmed'),
(2, '2021-01-22 00:00:00', 'confirmed'),
(2, '2021-02-28 23:59:59', 'timeout');


select * from signups;
select * from confirmations;


select 
    s.user_id,
    cast(
        avg(case when c.action = 'confirmed' then 1.0 else 0.0 end) as decimal(10,2)
    ) as confirmation_rate
from signups s 
left join confirmations c on s.user_id = c.user_id
group by s.user_id
