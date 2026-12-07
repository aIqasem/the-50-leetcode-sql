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
6.3 : 
1341. Movie Rating
*/
IF OBJECT_ID('dbo.Movies', 'U') IS NULL
    CREATE TABLE dbo.Movies (movie_id INT, title VARCHAR(30));

IF OBJECT_ID('dbo.Users', 'U') IS NULL
    CREATE TABLE dbo.Users (user_id INT, name VARCHAR(30));

IF OBJECT_ID('dbo.MovieRating', 'U') IS NULL
    CREATE TABLE dbo.MovieRating (movie_id INT, user_id INT, rating INT, created_at DATE);

TRUNCATE TABLE dbo.Movies;

INSERT INTO dbo.Movies (movie_id, title) VALUES (1, 'Avengers');
INSERT INTO dbo.Movies (movie_id, title) VALUES (2, 'Frozen 2');
INSERT INTO dbo.Movies (movie_id, title) VALUES (3, 'Joker');

TRUNCATE TABLE dbo.Users;

INSERT INTO dbo.Users (user_id, name) VALUES (1, 'Daniel');
INSERT INTO dbo.Users (user_id, name) VALUES (2, 'Monica');
INSERT INTO dbo.Users (user_id, name) VALUES (3, 'Maria');
INSERT INTO dbo.Users (user_id, name) VALUES (4, 'James');

TRUNCATE TABLE dbo.MovieRating;

INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (1, 1, 3, '2020-01-12');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (1, 2, 4, '2020-02-11');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (1, 3, 2, '2020-02-12');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (1, 4, 1, '2020-01-01');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (2, 1, 5, '2020-02-17');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (2, 2, 2, '2020-02-01');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (2, 3, 2, '2020-03-01');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (3, 1, 3, '2020-02-22');
INSERT INTO dbo.MovieRating (movie_id, user_id, rating, created_at) VALUES (3, 2, 4, '2020-02-25');

select * from Movies;

select * from Users;

select * from MovieRating;



-- get top rater
select top 1
    u.name
from MovieRating m join Users u
on m.user_id = u.user_id
group by m.user_id,u.name
order by count(*) desc, name;


-- get hi avg movie rated in February 2020
select top 1
    m.title
from MovieRating r join Movies m
on r.movie_id = m.movie_id
where r.created_at like '2020-02-__'
group by r.movie_id,m.title
order by avg(r.rating*1.0) desc, m.title;


-- union
with top_rater as (
    select top 1
        u.name
    from MovieRating m join Users u
    on m.user_id = u.user_id
    group by u.name 
    order by count(*) desc, u.name
), hi_avg_movie as (
    select top 1
        m.title
    from MovieRating r join Movies m
    on r.movie_id = m.movie_id
    where r.created_at >= '2020-02-01' and r.created_at < '2020-03-01'
    group by m.title
    order by avg(r.rating*1.0) desc, m.title
)
select name as results from top_rater
union all 
select title from hi_avg_movie 
