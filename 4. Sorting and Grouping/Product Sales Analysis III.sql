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
4.3 : 
1070. Product Sales Analysis III
*/
IF OBJECT_ID('dbo.Sales', 'U') IS NULL
    CREATE TABLE Sales (
        sale_id    INT,
        product_id INT,
        year       INT,
        quantity   INT,
        price      INT
    );

TRUNCATE TABLE Sales;
INSERT INTO Sales (sale_id, product_id, year, quantity, price) VALUES
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);

select * from Sales

select 
    product_id,
    year as first_year,
    quantity,
    price
from (
    select 
        product_id,
        year,
        quantity,
        price,
        rank() over(partition by product_id order by year) as year_rank
    from Sales
) t
where year_rank = 1

select 
    s1.product_id,
    s1.year as first_year,
    s1.quantity,
    s1.price
from 
    Sales s1 join (
        select 
            product_id,
            min(year) as year  
        from Sales
        group by product_id
    ) s2
on 
    s1.product_id = s2.product_id
    and s1.year = s2.year