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
4.7 : 
1045. Customers Who Bought All Products
*/
IF OBJECT_ID('dbo.Customer', 'U') IS NULL
    CREATE TABLE Customer (
        customer_id INT,
        product_key INT
    );

IF OBJECT_ID('dbo.Product', 'U') IS NULL
    CREATE TABLE Product (
        product_key INT
    );

TRUNCATE TABLE Customer;
INSERT INTO Customer (customer_id, product_key) VALUES
(1, 5),
(2, 6),
(3, 5),
(3, 6),
(1, 6);

TRUNCATE TABLE Product;
INSERT INTO Product (product_key) VALUES
(5),
(6);

select * from Customer;

select * from Product;


select 
    customer_id
from Customer
group by customer_id
having count(distinct product_key) = (select count(*) from Product)