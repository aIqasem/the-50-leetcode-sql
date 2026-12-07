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
6.2 : 
626. Exchange Seats
*/
IF OBJECT_ID('dbo.Seat', 'U') IS NULL
    CREATE TABLE dbo.Seat (id INT, student VARCHAR(255));

TRUNCATE TABLE dbo.Seat;

INSERT INTO dbo.Seat (id, student) VALUES (1, 'Abbot');
INSERT INTO dbo.Seat (id, student) VALUES (2, 'Doris');
INSERT INTO dbo.Seat (id, student) VALUES (3, 'Emerson');
INSERT INTO dbo.Seat (id, student) VALUES (4, 'Green');
INSERT INTO dbo.Seat (id, student) VALUES (5, 'Jeames');

select * from Seat;

select 
    id,
    case 
        when id % 2 = 1 then isnull(next_student, student)
        else isnull(prev_student, student)
    end as student
from (
        select
        id,
        student,
        lead(student) over(order by id) as next_student,
        lag(student) over(order by id) as prev_student
    from Seat
) t
order by id asc



-- if there were gaps in the ids ( the problem guarantees no gaps .. but just came in mind )
select
    id,
    case
        when rn % 2 = 1 then isnull(next_student, student)
        else prev_student
    end as student
from (
    select
        id,
        student,
        row_number() over(order by id) as rn,
        lead(student) over(order by id) as next_student,
        lag(student) over(order by id) as prev_student
    from Seat
) t
order by id