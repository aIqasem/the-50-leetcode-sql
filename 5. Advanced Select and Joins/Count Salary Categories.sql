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
5.7 : 
1907. Count Salary Categories
*/
IF OBJECT_ID('dbo.Accounts', 'U') IS NULL
    CREATE TABLE dbo.Accounts (account_id INT, income INT);

TRUNCATE TABLE dbo.Accounts;

INSERT INTO dbo.Accounts (account_id, income) VALUES (3, 108939);
INSERT INTO dbo.Accounts (account_id, income) VALUES (2, 12747);
INSERT INTO dbo.Accounts (account_id, income) VALUES (8, 87709);
INSERT INTO dbo.Accounts (account_id, income) VALUES (6, 91796);


with cated as (
    select
        account_id,
        income,
        case
            when income < 20000 then 'Low Salary'
            when income between 20000 and 50000 then 'Average Salary'
            else 'High Salary' end
        as category
    from Accounts
)
select
    category,
    count(*)
from cated
group by category;


-- get all cats ( joining with a col table having the 3 cats )
with accounts_categorized as (
    select
        account_id,
        income,
        case
            when income < 20000 then 'Low Salary'
            when income between 20000 and 50000 then 'Average Salary'
            else 'High Salary' end
        as category
    from Accounts
)
select
    all_cats.category,
    count(ac.account_id) as accounts_count
from (values ('Low Salary'), ('Average Salary'), ('High Salary')) as all_cats(category)
left join accounts_categorized ac on ac.category = all_cats.category
group by all_cats.category
