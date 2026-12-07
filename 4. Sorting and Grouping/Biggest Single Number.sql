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
4.6 : 
619. Biggest Single Number
*/
IF OBJECT_ID('dbo.MyNumbers', 'U') IS NULL
    CREATE TABLE MyNumbers (
        num INT
    );

TRUNCATE TABLE MyNumbers;
INSERT INTO MyNumbers (num) VALUES
(8),
(8),
(3),
(3),
(1),
(4),
(5),
(6);

select * from MyNumbers;


select
    max(num) as num
from (
    select 
        num
    from 
        MyNumbers
    group by 
        num
    having count(*) = 1
) t