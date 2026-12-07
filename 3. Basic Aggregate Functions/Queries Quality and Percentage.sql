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
3.5 : 
1211. Queries Quality and Percentage
*/
IF OBJECT_ID('dbo.Queries', 'U') IS NULL
    CREATE TABLE Queries (
        query_name VARCHAR(30),
        result     VARCHAR(50),
        position   INT,
        rating     INT
    );

TRUNCATE TABLE Queries;
INSERT INTO Queries (query_name, result, position, rating) VALUES
('Dog', 'Golden Retriever', 1,   5),
('Dog', 'German Shepherd',  2,   5),
('Dog', 'Mule',             200, 1),
('Cat', 'Shirazi',          5,   2),
('Cat', 'Siamese',          3,   3),
('Cat', 'Sphynx',           7,   4);


select
    query_name,
    cast(
        avg((rating) * 1.0 / position) as decimal(10,2)) 
    as quality,
    cast(
        avg(case when rating < 3 then 100.0 else 0 end) as decimal(10,2)) 
    as poor_query_percentage
from Queries
group by query_name;
