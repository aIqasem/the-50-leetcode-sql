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
3.3 : 
1193. Monthly Transactions I
*/
IF OBJECT_ID('dbo.Transactions', 'U') IS NULL
    CREATE TABLE Transactions (
        id         INT,
        country    VARCHAR(4),
        state      VARCHAR(10) CHECK (state IN ('approved', 'declined')),
        amount     INT,
        trans_date DATE
    );

TRUNCATE TABLE Transactions;
INSERT INTO Transactions (id, country, state, amount, trans_date) VALUES
(121, 'US', 'approved', 1000, '2018-12-18'),
(122, 'US', 'declined', 2000, '2018-12-19'),
(123, 'US', 'approved', 2000, '2019-01-01'),
(124, 'DE', 'approved', 2000, '2019-01-07');

select
    format(trans_date, 'yyyy-MM') as month,
    country,
    count(*) as trans_count,
    count(case when state = 'approved' then 1 end) as approved_count,
    sum(amount) as trans_total_amount,
    sum(case when state = 'approved' then amount else 0 end) as approved_total_amount 
from Transactions
group by format(trans_date, 'yyyy-MM'), country;

select
    convert(varchar(7), trans_date, 23) as month,
    country,
    count(*) as trans_count,
    count(case when state = 'approved' then 1 end) as approved_count,
    sum(amount) as trans_total_amount,
    sum(case when state = 'approved' then amount else 0 end) as approved_total_amount 
from Transactions
group by convert(varchar(7), trans_date, 23), country;

