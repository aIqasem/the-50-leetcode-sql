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
7.7 : 
1517. Find Users With Valid E-Mails
*/
IF OBJECT_ID('dbo.Users', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        user_id int,
        name    varchar(30),
        mail    varchar(50)
    );
END;

TRUNCATE TABLE dbo.Users;

INSERT INTO dbo.Users (user_id, name, mail) VALUES (1, 'Winston', 'winston@leetcode.com');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (2, 'Jonathan', 'jonathanisgreat');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (3, 'Annabelle', 'bella-@leetcode.com');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (4, 'Sally', 'sally.come@leetcode.com');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (5, 'Marwan', 'quarz#2020@leetcode.com');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (6, 'David', 'david69@gmail.com');
INSERT INTO dbo.Users (user_id, name, mail) VALUES (7, 'Shapiro', '.shapo@leetcode.com');

select * from Users
where 
    mail collate Latin1_General_CS_AS like '[a-zA-Z]%@leetcode.com'
    and left(mail, len(mail) - 13) not like '_%[^a-zA-Z0-9_.-]%'

/*
about this Latin1_General_CS_AS
    ➪ Latin1_General .. The language-alphabet rules used for sorting ( Western European )
    ➪ CS .. Case Sensitive ( opposite : CI )
    ➪ AS .. Accent Sensitive .. e ≠ é ( opposite AI )
    just using like leetcode does not force matching only on lowercase leetcode .. so we 
*/
