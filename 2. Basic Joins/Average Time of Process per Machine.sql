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
2.5 : 
1661. Average Time of Process per Machine
*/
IF OBJECT_ID('dbo.Activity', 'U') IS NULL
    CREATE TABLE Activity (
        machine_id    INT,
        process_id    INT,
        activity_type VARCHAR(10) CHECK (activity_type IN ('start', 'end')),
        timestamp     FLOAT
    );

TRUNCATE TABLE Activity;
INSERT INTO Activity (machine_id, process_id, activity_type, timestamp) VALUES
(0, 0, 'start', 0.712),
(0, 0, 'end',   1.52),
(0, 1, 'start', 3.14),
(0, 1, 'end',   4.12),
(1, 0, 'start', 0.55),
(1, 0, 'end',   1.55),
(1, 1, 'start', 0.43),
(1, 1, 'end',   1.42),
(2, 0, 'start', 4.1),
(2, 0, 'end',   4.512),
(2, 1, 'start', 2.5),
(2, 1, 'end',   5);


select 
    a.machine_id,
    round(avg(a2.timestamp - a.timestamp), 3) as processing_time
from 
    Activity a join Activity a2 
on	
    a.machine_id = a2.machine_id 
    and	a.process_id = a2.process_id 
    and a.activity_type = 'start'
	and a2.activity_type = 'end'
group by a.machine_id;