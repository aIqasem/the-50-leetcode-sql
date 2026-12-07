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
1.4 : 
1148. Article Views I
*/
IF OBJECT_ID('dbo.Views', 'U') IS NULL
    CREATE TABLE Views (
        article_id INT,
        author_id  INT,
        viewer_id  INT,
        view_date  DATE
    );

TRUNCATE TABLE Views;
INSERT INTO Views (article_id, author_id, viewer_id, view_date) VALUES
(1, 3, 5, '2019-08-01'),
(1, 3, 6, '2019-08-02'),
(2, 7, 7, '2019-08-01'),
(2, 7, 6, '2019-08-02'),
(4, 7, 1, '2019-07-22'),
(3, 4, 4, '2019-07-21'),
(3, 4, 4, '2019-07-21');


select 
    distinct author_id as id
from 
    Views
where 
    author_id = viewer_id
order by id asc