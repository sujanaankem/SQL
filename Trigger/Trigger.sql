/*=========================================
    AFTER TRIGGER EXAMPLE
=========================================*/

----------------------------------------
-- CREATE TABLE
----------------------------------------
CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Marks INT
);

----------------------------------------
-- CREATE AFTER INSERT TRIGGER
----------------------------------------
CREATE TRIGGER trg_AfterInsert
ON Students
AFTER INSERT
AS
BEGIN
    PRINT 'New Student Record Inserted Successfully';
END;
GO

----------------------------------------
-- INSERT RECORD
----------------------------------------
INSERT INTO Students
VALUES
(1, 'Rahul', 80);

----------------------------------------
-- VIEW DATA
----------------------------------------
SELECT * FROM Students;