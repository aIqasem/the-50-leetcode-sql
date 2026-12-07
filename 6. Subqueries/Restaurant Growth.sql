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
6.4 : 
1321. Restaurant Growth
*/
IF OBJECT_ID('dbo.Customer', 'U') IS NULL
    CREATE TABLE dbo.Customer (customer_id INT, name VARCHAR(20), visited_on DATE, amount INT);

TRUNCATE TABLE dbo.Customer;

INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (1, 'Jhon', '2019-01-01', 100);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (2, 'Daniel', '2019-01-02', 110);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (3, 'Jade', '2019-01-03', 120);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (4, 'Khaled', '2019-01-04', 130);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (5, 'Winston', '2019-01-05', 110);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (6, 'Elvis', '2019-01-06', 140);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (7, 'Anna', '2019-01-07', 150);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (8, 'Maria', '2019-01-08', 80);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (9, 'Jaze', '2019-01-09', 110);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (1, 'Jhon', '2019-01-10', 130);
INSERT INTO dbo.Customer (customer_id, name, visited_on, amount) VALUES (3, 'Jade', '2019-01-10', 150);

select * from Customer;


with daily_amount as (
    select 
        visited_on,
        sum(amount) as amount
    from Customer
    group by visited_on
)
select 
    *
from (
    select
        visited_on,
        sum(amount) over(order by visited_on rows between 6 preceding and current row) as amount,
        cast(avg(amount*1.0) over(order by visited_on rows between 6 preceding and current row) as decimal(10,2)) as average_amount 
    from daily_amount

) t 
where datediff(day, (select min(visited_on) from daily_amount), visited_on) >= 6
order by visited_on

