/*=================================
    INDEXES IN SQL SERVER
=================================*/

----------------------------------
-- CREATE TABLE
----------------------------------
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Email VARCHAR(100),
    Department VARCHAR(50)
);

----------------------------------
-- INSERT DATA
----------------------------------
INSERT INTO Employees
VALUES
(101, 'Rahul', 'rahul@gmail.com', 'IT'),
(102, 'Priya', 'priya@gmail.com', 'HR'),
(103, 'Kiran', 'kiran@gmail.com', 'Finance'),
(104, 'Anjali', 'anjali@gmail.com', 'IT');

----------------------------------
-- CREATE INDEX
----------------------------------
CREATE INDEX IX_EmployeeName
ON Employees(EmployeeName);

----------------------------------
-- CREATE UNIQUE INDEX
----------------------------------
CREATE UNIQUE INDEX IX_Email
ON Employees(Email);

----------------------------------
-- USING THE INDEXED COLUMN
----------------------------------
SELECT *
FROM Employees
WHERE EmployeeName = 'Rahul';

----------------------------------
-- USING THE UNIQUE INDEXED COLUMN
----------------------------------
SELECT *
FROM Employees
WHERE Email = 'priya@gmail.com';