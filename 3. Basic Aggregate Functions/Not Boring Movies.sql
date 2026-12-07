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
3.1 : 
620. Not Boring Movies
*/
IF OBJECT_ID('dbo.cinema', 'U') IS NULL
    CREATE TABLE cinema (id INT, movie VARCHAR(255), description VARCHAR(255), rating DECIMAL(2,1));

TRUNCATE TABLE cinema;
INSERT INTO cinema (id, movie, description, rating) VALUES
(1, 'War', 'great 3D', 8.9),
(2, 'Science', 'fiction', 8.5),
(3, 'irish', 'boring', 6.2),
(4, 'Ice song', 'Fantacy', 8.6),
(5, 'House card', 'Interesting', 9.1);


select
    id, movie, description, rating
from cinema
where description != 'boring'
and id % 2 !=0
order by rating desc


