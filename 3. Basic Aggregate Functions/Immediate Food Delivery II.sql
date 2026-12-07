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
3.7 : 
1174. Immediate Food Delivery II
*/
IF OBJECT_ID('dbo.Delivery', 'U') IS NULL
    CREATE TABLE Delivery (
        delivery_id                 INT,
        customer_id                 INT,
        order_date                  DATE,
        customer_pref_delivery_date DATE
    );

TRUNCATE TABLE Delivery;
INSERT INTO Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) VALUES
(1, 1, '2019-08-01', '2019-08-02'),
(2, 2, '2019-08-02', '2019-08-02'),
(3, 1, '2019-08-11', '2019-08-12'),
(4, 3, '2019-08-24', '2019-08-24'),
(5, 3, '2019-08-21', '2019-08-22'),
(6, 2, '2019-08-11', '2019-08-13'),
(7, 4, '2019-08-09', '2019-08-09');



select 
    cast(avg(case when order_date = customer_pref_delivery_date then 100.0 else 0 end) as decimal(10,2)) 
    as immediate_percentage
from (
    select
        order_date,
        customer_pref_delivery_date,
        row_number() over (partition by customer_id order by order_date) as order_rank
    from Delivery
) ranked
where order_rank = 1