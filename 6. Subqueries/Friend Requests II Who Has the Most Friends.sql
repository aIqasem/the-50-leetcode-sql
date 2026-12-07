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
6.5 : 
602. Friend Requests II: Who Has the Most Friends
*/
IF OBJECT_ID('dbo.RequestAccepted', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.RequestAccepted (
        requester_id int NOT NULL,
        accepter_id  int NULL,
        accept_date  date NULL
    );
END;

TRUNCATE TABLE dbo.RequestAccepted;

INSERT INTO dbo.RequestAccepted (requester_id, accepter_id, accept_date) VALUES (1, 2, '2016-06-03');
INSERT INTO dbo.RequestAccepted (requester_id, accepter_id, accept_date) VALUES (1, 3, '2016-06-08');
INSERT INTO dbo.RequestAccepted (requester_id, accepter_id, accept_date) VALUES (2, 3, '2016-06-08');
INSERT INTO dbo.RequestAccepted (requester_id, accepter_id, accept_date) VALUES (3, 4, '2016-06-09');

select * from RequestAccepted;


with ids as (
    select requester_id as id from RequestAccepted
    union
    select accepter_id from RequestAccepted
),
sent as (
    select requester_id as id, count(*) as cnt
    from RequestAccepted
    group by requester_id
),
accepted as (
    select accepter_id as id, count(*) as cnt
    from RequestAccepted
    group by accepter_id
)
select top 1
    i.id,
    isnull(s.cnt, 0) + isnull(a.cnt, 0) as num
from ids i
left join sent s on s.id = i.id
left join accepted a on a.id = i.id
order by num desc


select top 1
    t.id, count(t.id) as num
from (
    select 
        requester_id as id
    from RequestAccepted
    union all 
    select 
        accepter_id
    from RequestAccepted
) t
group by t.id
order by num desc;