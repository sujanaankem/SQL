-- Create Student Table
CREATE TABLE Students
(
    StudentID INT,
    StudentName VARCHAR(50),
    Marks INT
);

-- Insert Data
INSERT INTO Students
VALUES
(1, 'Rahul', 80),
(2, 'Priya', 90),
(3, 'Anjali', 70),
(4, 'Kiran', 95);

---------------------------------------------------
-- 1. SUBQUERY
-- Students with marks greater than average marks
---------------------------------------------------

SELECT *
FROM Students
WHERE Marks >
(
    SELECT AVG(Marks)
    FROM Students
);

---------------------------------------------------
-- 2. IN WITH SUBQUERY
-- Students having marks 80 or 90
---------------------------------------------------

SELECT *
FROM Students
WHERE Marks IN
(
    SELECT Marks
    FROM Students
    WHERE Marks IN (80, 90)
);

---------------------------------------------------
-- 3. EXISTS
-- Check if any student has marks above 90
---------------------------------------------------

SELECT *
FROM Students S
WHERE EXISTS
(
    SELECT *
    FROM Students
    WHERE Marks > 90
);

---------------------------------------------------
-- 4. CTE (Common Table Expression)
-- Students with marks greater than 80
---------------------------------------------------

WITH StudentCTE AS
(
    SELECT *
    FROM Students
    WHERE Marks > 80
)
SELECT *
FROM StudentCTE;


-----------------------------------------------------------------------------------------------------------------------------



-- --------------------------------------------------
-- 1. CREATE & POPULATE TABLES FIRST
-- --------------------------------------------------
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY, 
    DepartmentName VARCHAR(50)
);

INSERT INTO Departments VALUES 
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10, 2)
);

INSERT INTO Employees VALUES 
(101, 'Alice', 1, 75000),
(102, 'Bob', 2, 55000),
(103, 'Charlie', 1, 82000),
(104, 'Diana', 3, 60000);

-- --------------------------------------------------
-- 2. SUBQUERY: Employees earning above average salary
-- --------------------------------------------------
SELECT * 
FROM Employees 
WHERE Salary > (
    SELECT AVG(Salary) 
    FROM Employees
);

-- --------------------------------------------------
-- 3. IN WITH SUBQUERY: Employees working in IT Department
-- --------------------------------------------------
SELECT * 
FROM Employees 
WHERE DepartmentID IN (
    SELECT DepartmentID 
    FROM Departments 
    WHERE DepartmentName = 'IT'
);