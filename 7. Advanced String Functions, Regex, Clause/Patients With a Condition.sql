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
7.2 : 
1527. Patients With a Condition
*/
IF OBJECT_ID('dbo.Patients', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Patients (
        patient_id   int,
        patient_name varchar(30),
        conditions   varchar(100)
    );
END;

TRUNCATE TABLE dbo.Patients;

INSERT INTO dbo.Patients (patient_id, patient_name, conditions) VALUES (1, 'Daniel', 'YFEV COUGH');
INSERT INTO dbo.Patients (patient_id, patient_name, conditions) VALUES (2, 'Alice', '');
INSERT INTO dbo.Patients (patient_id, patient_name, conditions) VALUES (3, 'Bob', 'DIAB100 MYOP');
INSERT INTO dbo.Patients (patient_id, patient_name, conditions) VALUES (4, 'George', 'ACNE DIAB100');
INSERT INTO dbo.Patients (patient_id, patient_name, conditions) VALUES (5, 'Alain', 'DIAB201');

select
    patient_id,
    patient_name,
    conditions
from Patients
where conditions like 'DIAB1%' or conditions like '% DIAB1%'