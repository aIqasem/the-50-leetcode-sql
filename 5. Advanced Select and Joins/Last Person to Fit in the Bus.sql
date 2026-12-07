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
5.6 : 
1204. Last Person to Fit in the Bus
*/
IF OBJECT_ID('dbo.Queue', 'U') IS NULL
    CREATE TABLE dbo.Queue (person_id INT, person_name VARCHAR(30), weight INT, turn INT);

TRUNCATE TABLE dbo.Queue;

INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (5, 'Alice', 250, 1);
INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (4, 'Bob', 175, 5);
INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (3, 'Alex', 350, 2);
INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (6, 'John Cena', 400, 3);
INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (1, 'Winston', 500, 6);
INSERT INTO dbo.Queue (person_id, person_name, weight, turn) VALUES (2, 'Marie', 200, 4);


select
    top 1 last_person as person_name
from (
    select
        *,
        sum(weight) over(
            order by turn
            rows between unbounded preceding and current row
        ) as cumm_weight,
        lag(person_name) over(order by turn) as last_person
    from Queue
) t
where cumm_weight > 1000
order by turn


-- more Straightforward  .. no lag
select
    top 1 person_name 
from (
    select 
        person_name,
        turn,
        sum(weight) over(
            order by turn 
            rows between unbounded preceding and current row
        ) as cumm_weight
    from Queue
    ) t
where cumm_weight <= 1000
order by turn desc