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
7.3 : 
196. Delete Duplicate Emails
*/
IF OBJECT_ID('dbo.Person', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Person (
        Id    int,
        Email varchar(255)
    );
END;

TRUNCATE TABLE dbo.Person;

INSERT INTO dbo.Person (Id, Email) VALUES (1, 'john@example.com');
INSERT INTO dbo.Person (Id, Email) VALUES (2, 'bob@example.com');
INSERT INTO dbo.Person (Id, Email) VALUES (3, 'john@example.com');

select * from Person

select 
    min(Id) as Id,
    Email
from Person
group by Email
order by Id;

-- delete 
delete from Person
where Id not in (
    select 
        min(Id)
    from Person
    group by Email
);

with ranked as (
    select 
        row_number() over(partition by Email order by Id ) as rn
    from Person
)
delete from ranked
where rn > 1;