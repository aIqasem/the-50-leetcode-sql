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
2.2 : 
1068. Product Sales Analysis I
*/
IF OBJECT_ID('dbo.Sales', 'U') IS NULL
    CREATE TABLE Sales (
        sale_id    INT,
        product_id INT,
        year       INT,
        quantity   INT,
        price      INT
    );

IF OBJECT_ID('dbo.Product', 'U') IS NULL
    CREATE TABLE Product (
        product_id   INT,
        product_name VARCHAR(10)
    );

TRUNCATE TABLE Sales;
INSERT INTO Sales (sale_id, product_id, year, quantity, price) VALUES
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);

TRUNCATE TABLE Product;
INSERT INTO Product (product_id, product_name) VALUES
(100, 'Nokia'),
(200, 'Apple'),
(300, 'Samsung');


select
    product_name,
    year,
    price
from Sales join Product
on Sales.product_id = Product.product_id