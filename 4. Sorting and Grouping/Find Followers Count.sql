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
4.5 : 
1729. Find Followers Count
*/
IF OBJECT_ID('dbo.Followers', 'U') IS NULL
    CREATE TABLE Followers (
        user_id     INT,
        follower_id INT
    );

TRUNCATE TABLE Followers;
INSERT INTO Followers (user_id, follower_id) VALUES
(0, 1),
(1, 0),
(2, 0),
(2, 1);

select * from Followers;

select 
    user_id,
    count(follower_id) as followers_count
from Followers
group by user_id
order by user_id asc