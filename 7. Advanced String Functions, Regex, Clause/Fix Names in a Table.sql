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
7.1 : 
1667. Fix Names in a Table
*/
IF OBJECT_ID('dbo.Users', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        user_id int,
        name    varchar(40)
    );
END;

TRUNCATE TABLE dbo.Users;

INSERT INTO dbo.Users (user_id, name) VALUES (1, 'aLice');
INSERT INTO dbo.Users (user_id, name) VALUES (2, 'bOB');

select * from Users;

select 
    user_id,
    concat(
        left(upper(name), 1),
        lower(substring(name,2,len(name)))
    ) as name
from Users
order by user_id