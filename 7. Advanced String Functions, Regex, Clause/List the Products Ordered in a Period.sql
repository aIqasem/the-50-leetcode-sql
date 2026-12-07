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
7.6 : 
1327. List the Products Ordered in a Period
*/
IF OBJECT_ID('dbo.Products', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products (
        product_id       int,
        product_name     varchar(40),
        product_category varchar(40)
    );
END;

IF OBJECT_ID('dbo.Orders', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders (
        product_id int,
        order_date date,
        unit       int
    );
END;

TRUNCATE TABLE dbo.Products;

INSERT INTO dbo.Products (product_id, product_name, product_category) VALUES (1, 'Leetcode Solutions', 'Book');
INSERT INTO dbo.Products (product_id, product_name, product_category) VALUES (2, 'Jewels of Stringology', 'Book');
INSERT INTO dbo.Products (product_id, product_name, product_category) VALUES (3, 'HP', 'Laptop');
INSERT INTO dbo.Products (product_id, product_name, product_category) VALUES (4, 'Lenovo', 'Laptop');
INSERT INTO dbo.Products (product_id, product_name, product_category) VALUES (5, 'Leetcode Kit', 'T-shirt');

TRUNCATE TABLE dbo.Orders;

INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (1, '2020-02-05', 60);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (1, '2020-02-10', 70);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (2, '2020-01-18', 30);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (2, '2020-02-11', 80);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (3, '2020-02-17', 2);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (3, '2020-02-24', 3);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (4, '2020-03-01', 20);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (4, '2020-03-04', 30);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (4, '2020-03-04', 60);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (5, '2020-02-25', 50);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (5, '2020-02-27', 50);
INSERT INTO dbo.Orders (product_id, order_date, unit) VALUES (5, '2020-03-01', 50);


select * from Products;


select
    p.product_name,
    sum(o.unit) as unit
from Orders o join Products p on o.product_id = p.product_id
where 
    o.order_date between '2020-02-01' and '2020-02-29'
group by o.product_id, p.product_name
having sum(o.unit) >= 100



select p.product_name, o.unit
from (
    select product_id, sum(unit) as unit
    from Orders
    where order_date between '2020-02-01' and '2020-02-29'
    group by product_id
    having sum(unit) >= 100
) o
join Products p on p.product_id = o.product_id;