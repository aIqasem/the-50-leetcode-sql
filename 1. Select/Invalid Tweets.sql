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
1.5 : 
1683. Invalid Tweets
*/
IF OBJECT_ID('dbo.Tweets', 'U') IS NULL
    CREATE TABLE Tweets (
        tweet_id INT,
        content  VARCHAR(50)
    );

TRUNCATE TABLE Tweets;
INSERT INTO Tweets (tweet_id, content) VALUES
(1, 'Let us Code'),
(2, 'More than fifteen chars are here!');


select 
    tweet_id
from 
    Tweets
where len(content) > 15;

-- 16 _
select 
    tweet_id
from Tweets
where content like '%________________%'