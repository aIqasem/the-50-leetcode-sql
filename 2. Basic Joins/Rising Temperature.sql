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
2.4 : 
197. Rising Temperature
*/
IF OBJECT_ID('dbo.Weather', 'U') IS NULL
    CREATE TABLE Weather (
        id          INT,
        recordDate  DATE,
        temperature INT
    );

TRUNCATE TABLE Weather;
INSERT INTO Weather (id, recordDate, temperature) VALUES
(1, '2015-01-01', 10),
(2, '2015-01-02', 25),
(3, '2015-01-03', 20),
(4, '2015-01-04', 30);


select 
    w2.id as Id
from 
    Weather w1 join Weather w2
on 
    datediff(day, w1.recordDate , w2.recordDate) = 1
where w2.temperature  > w1.temperature