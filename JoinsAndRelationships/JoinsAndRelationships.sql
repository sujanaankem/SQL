/*=========================================
    JOINS IN SQL SERVER (SSMS)

    1. INNER JOIN
    2. JOIN THREE TABLES
    3. LEFT JOIN
    4. RIGHT JOIN
    5. FULL OUTER JOIN
    6. CROSS JOIN
    7. SELF JOIN
=========================================*/

--------------------------------------------------
-- TABLE 1: Departments
--------------------------------------------------
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

INSERT INTO Departments
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

--------------------------------------------------
-- TABLE 2: Employees
--------------------------------------------------
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    ManagerID INT NULL
);

INSERT INTO Employees
VALUES
(101, 'Rahul', 1, NULL),
(102, 'Priya', 2, 101),
(103, 'Kiran', 3, 101),
(104, 'Anjali', 1, 101),
(105, 'Ravi', NULL, 102);

--------------------------------------------------
-- TABLE 3: Projects
--------------------------------------------------
CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(50),
    EmployeeID INT
);

INSERT INTO Projects
VALUES
(1, 'Attendance System', 101),
(2, 'Payroll App', 102),
(3, 'Banking Portal', 103),
(4, 'E-Commerce Site', 104);

--------------------------------------------------
-- VIEW DATA
--------------------------------------------------

SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Projects;

--------------------------------------------------
-- 1. INNER JOIN
-- Returns matching records from both tables
--------------------------------------------------

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

--------------------------------------------------
-- 2. JOIN THREE TABLES
--------------------------------------------------

SELECT
    E.EmployeeName,
    D.DepartmentName,
    P.ProjectName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID
INNER JOIN Projects P
ON E.EmployeeID = P.EmployeeID;

--------------------------------------------------
-- 3. LEFT JOIN
-- All records from Employees
-- Matching records from Departments
--------------------------------------------------

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
LEFT JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

--------------------------------------------------
-- 4. RIGHT JOIN
-- All records from Departments
-- Matching records from Employees
--------------------------------------------------

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
RIGHT JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

--------------------------------------------------
-- 5. FULL OUTER JOIN
-- All records from both tables
--------------------------------------------------

SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
FULL OUTER JOIN Departments D
ON E.DepartmentID = D.DepartmentID;

--------------------------------------------------
-- 6. CROSS JOIN
-- Cartesian Product
--------------------------------------------------

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees E
CROSS JOIN Departments D;

--------------------------------------------------
-- 7. SELF JOIN
-- Employee and Manager
--------------------------------------------------

SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmployeeID;

--------------------------------------------------
-- COMBINED INTERVIEW EXAMPLE
--------------------------------------------------

SELECT
    E.EmployeeName,
    D.DepartmentName,
    P.ProjectName
FROM Employees E
INNER JOIN Departments D
ON E.DepartmentID = D.DepartmentID
INNER JOIN Projects P
ON E.EmployeeID = P.EmployeeID;