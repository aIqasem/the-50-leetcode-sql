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
6.6 : 
585. Investments in 2016
*/
IF OBJECT_ID('dbo.Insurance', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Insurance (
        pid      int,
        tiv_2015 float,
        tiv_2016 float,
        lat      float,
        lon      float
    );
END;

TRUNCATE TABLE dbo.Insurance;

INSERT INTO dbo.Insurance (pid, tiv_2015, tiv_2016, lat, lon) VALUES (1, 10, 5, 10, 10);
INSERT INTO dbo.Insurance (pid, tiv_2015, tiv_2016, lat, lon) VALUES (2, 20, 20, 20, 20);
INSERT INTO dbo.Insurance (pid, tiv_2015, tiv_2016, lat, lon) VALUES (3, 10, 30, 20, 20);
INSERT INTO dbo.Insurance (pid, tiv_2015, tiv_2016, lat, lon) VALUES (4, 10, 40, 40, 40);

select * from Insurance;

select 
    cast(sum(tiv_2016 * 1.0 ) as decimal(10,2)) as tiv_2016 
from (
    select 
        count(tiv_2015) over(partition by tiv_2015) as shares_15,
        tiv_2016,
        count(*) over(partition by lat, lon) as shares_loc
    from Insurance
) t 
where shares_15 > 1 and shares_loc = 1
