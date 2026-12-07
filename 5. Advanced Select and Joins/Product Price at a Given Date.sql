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
5.5 : 
1164. Product Price at a Given Date
*/
IF OBJECT_ID('dbo.Products', 'U') IS NULL
    CREATE TABLE dbo.Products (product_id INT, new_price INT, change_date DATE);

TRUNCATE TABLE dbo.Products;

INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (1, 20, '2019-08-14');
INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (2, 50, '2019-08-14');
INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (1, 30, '2019-08-15');
INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (1, 35, '2019-08-16');
INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (2, 65, '2019-08-17');
INSERT INTO dbo.Products (product_id, new_price, change_date) VALUES (3, 20, '2019-08-18');


select * from Products;

select
    product_id,
    price
from (
    select 
        product_id,
        new_price as price,
        change_date,
        rank() over(partition by product_id order by change_date desc) as rn
    from Products 
    where change_date <= '2019-08-16'
) t
where rn = 1;


select
    p.product_id,
    isnull(price, 10) as price
from 
    (select distinct product_id from Products) p
    left join (
        select
            product_id,
            price
        from (
            select 
                product_id,
                new_price as price,
                change_date,
                row_number() over(partition by product_id order by change_date desc) as rn
            from Products 
            where change_date <= '2019-08-16'
        ) t
        where rn = 1
) updated_prices on p.product_id = updated_prices.product_id