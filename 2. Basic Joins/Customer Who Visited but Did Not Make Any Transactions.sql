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
2.3 : 
1581. Customer Who Visited but Did Not Make Any Transactions
*/
IF OBJECT_ID('dbo.Visits', 'U') IS NULL
    CREATE TABLE Visits (
        visit_id    INT,
        customer_id INT
    );

IF OBJECT_ID('dbo.Transactions', 'U') IS NULL
    CREATE TABLE Transactions (
        transaction_id INT,
        visit_id       INT,
        amount         INT
    );

TRUNCATE TABLE Visits;
INSERT INTO Visits (visit_id, customer_id) VALUES
(1, 23),
(2, 9),
(4, 30),
(5, 54),
(6, 96),
(7, 54),
(8, 54);

TRUNCATE TABLE Transactions;
INSERT INTO Transactions (transaction_id, visit_id, amount) VALUES
(2,  5, 310),
(3,  5, 300),
(9,  5, 200),
(12, 1, 910),
(13, 2, 970);


select 
    customer_id,
    count(Visits.visit_id) as count_no_trans
from Visits left join Transactions
on Visits.visit_id = Transactions.visit_id
where transaction_id is null
group by customer_id