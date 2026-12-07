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
3.2 : 
1251. Average Selling Price
*/
IF OBJECT_ID('dbo.Prices', 'U') IS NULL
    CREATE TABLE Prices (product_id INT, start_date DATE, end_date DATE, price INT);

IF OBJECT_ID('dbo.UnitsSold', 'U') IS NULL
    CREATE TABLE UnitsSold (product_id INT, purchase_date DATE, units INT);

TRUNCATE TABLE Prices;
INSERT INTO Prices (product_id, start_date, end_date, price) VALUES
(1, '2019-02-17', '2019-02-28', 5),
(1, '2019-03-01', '2019-03-22', 20),
(2, '2019-02-01', '2019-02-20', 15),
(2, '2019-02-21', '2019-03-31', 30);

TRUNCATE TABLE UnitsSold;
INSERT INTO UnitsSold (product_id, purchase_date, units) VALUES
(1, '2019-02-25', 100),
(1, '2019-03-01', 15),
(2, '2019-02-10', 200),
(2, '2019-03-22', 30);


select
    p.product_id,
    cast(
        isnull(1.0 * sum(p.price * u.units) / nullif(sum(u.units), 0), 0)
        as decimal(10, 2)
    ) as average_price
from Prices p
left join UnitsSold u
    on p.product_id = u.product_id
   and u.purchase_date between p.start_date and p.end_date
group by p.product_id


