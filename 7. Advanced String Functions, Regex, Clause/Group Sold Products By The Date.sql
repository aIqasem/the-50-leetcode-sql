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
7.5 : 
1484. Group Sold Products By The Date
*/
IF OBJECT_ID('dbo.Activities', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Activities (
        sell_date date,
        product   varchar(20)
    );
END;

TRUNCATE TABLE dbo.Activities;

INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-05-30', 'Headphone');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-06-01', 'Pencil');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-06-02', 'Mask');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-05-30', 'Basketball');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-06-01', 'Bible');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-06-02', 'Mask');
INSERT INTO dbo.Activities (sell_date, product) VALUES ('2020-05-30', 'T-Shirt');


select
    sell_date,
    count(*) as num_sold,
    string_agg(product, ',') within group (order by product) as products
from (select distinct sell_date, product from Activities) a
group by sell_date
order by sell_date;