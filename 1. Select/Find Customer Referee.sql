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
1.2 : 
584. Find Customer Referee
*/
IF OBJECT_ID('dbo.Customer', 'U') IS NULL
    CREATE TABLE Customer (
        id         INT,
        name       VARCHAR(25),
        referee_id INT
    );

TRUNCATE TABLE Customer;
INSERT INTO Customer (id, name, referee_id) VALUES
(1, 'Will', NULL),
(2, 'Jane', NULL),
(3, 'Alex', 2),
(4, 'Bill', NULL),
(5, 'Zack', 1),
(6, 'Mark', 2);


select 
    name
from 
    Customer
where 
    referee_id != 2 
    or referee_id is null