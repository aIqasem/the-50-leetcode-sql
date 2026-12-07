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
1.1 : 
1757. Recyclable and Low Fat Products
*/
IF OBJECT_ID('dbo.Products', 'U') IS NULL
    CREATE TABLE Products (
        product_id INT,
        low_fats   CHAR(1) CHECK (low_fats IN ('Y', 'N')),
        recyclable CHAR(1) CHECK (recyclable IN ('Y', 'N'))
    );

TRUNCATE TABLE Products;
INSERT INTO Products (product_id, low_fats, recyclable) VALUES
(0, 'Y', 'N'),
(1, 'Y', 'Y'),
(2, 'N', 'Y'),
(3, 'Y', 'Y'),
(4, 'N', 'N');


select 
    product_id
from 
    Products
where 
    low_fats = 'Y'
    and recyclable = 'Y';