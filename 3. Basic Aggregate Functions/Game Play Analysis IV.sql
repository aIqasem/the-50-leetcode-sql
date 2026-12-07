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
3.8 : 
550. Game Play Analysis IV
*/
IF OBJECT_ID('dbo.Activity', 'U') IS NULL
    CREATE TABLE Activity (
        player_id    INT,
        device_id    INT,
        event_date   DATE,
        games_played INT
    );

TRUNCATE TABLE Activity;
INSERT INTO Activity (player_id, device_id, event_date, games_played) VALUES
(1, 2, '2016-03-01', 5),
(1, 2, '2016-03-02', 6),
(2, 3, '2017-06-25', 1),
(3, 1, '2016-03-02', 0),
(3, 4, '2018-07-03', 5);

select * from Activity;

select
    cast(
        avg(case when datediff(day, event_date,next_event_date) = 1 then 1.0 else 0 end) as decimal(10,2) 
    ) as fraction 
from (
    select
        player_id,
        event_date,
        lead(event_date) over(partition by player_id order by event_date) as next_event_date,
        row_number() over(partition by player_id order by event_date) as first_login
    from Activity
) t
where first_login = 1


-- better version with no window functions
with first_logins as ( 
    select 
        player_id,
        min(event_date) as first_login
    from Activity
    group by player_id
)
select 
    cast(
        count(a.player_id) * 1.0 / count(*) as decimal(10,2)
    ) as fraction
from 
    first_logins f left join Activity a
on 
    f.player_id = a.player_id
    and a.event_date = dateadd(day, 1, f.first_login)
