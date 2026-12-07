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
5.3 : 
610. Triangle Judgement
*/
IF OBJECT_ID('dbo.Triangle', 'U') IS NULL
    CREATE TABLE dbo.Triangle (x INT, y INT, z INT);

TRUNCATE TABLE dbo.Triangle;

INSERT INTO dbo.Triangle (x, y, z) VALUES (13, 15, 30);
INSERT INTO dbo.Triangle (x, y, z) VALUES (10, 20, 15);


select
    x,y,z,
    case 
        when x + y > z and x + z > y and y + z > x then 'Yes' else 'No' end as triangle 
from Triangle
