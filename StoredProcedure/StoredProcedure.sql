/*=========================================
    STORED PROCEDURE
    INPUT PARAMETERS
    SCALAR FUNCTION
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
-- INSERT DATA
----------------------------------------
INSERT INTO Students
VALUES
(1, 'Rahul', 80),
(2, 'Priya', 90),
(3, 'Kiran', 70);

----------------------------------------
-- VIEW DATA
----------------------------------------
SELECT * FROM Students;

----------------------------------------
-- STORED PROCEDURE WITH INPUT PARAMETER
----------------------------------------
CREATE PROCEDURE GetStudentByID
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM Students
    WHERE StudentID = @StudentID;
END;
GO

----------------------------------------
-- EXECUTE STORED PROCEDURE
----------------------------------------
EXEC GetStudentByID 2;

----------------------------------------
-- SCALAR USER-DEFINED FUNCTION
----------------------------------------
CREATE FUNCTION GetBonusMarks
(
    @Marks INT
)
RETURNS INT
AS
BEGIN
    RETURN @Marks + 5;
END;
GO

----------------------------------------
-- CALL SCALAR FUNCTION
----------------------------------------
SELECT
    StudentID,
    StudentName,
    Marks,
    dbo.GetBonusMarks(Marks) AS BonusMarks
FROM Students;