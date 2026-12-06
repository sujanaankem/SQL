-- 1. CREATE TABLES
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary INT CHECK (Salary > 0),
    City VARCHAR(50) DEFAULT 'Hyderabad',
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 2. INSERT DATA
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
    (1, 'IT'),
    (2, 'HR');

INSERT INTO Employees (EmployeeID, EmployeeName, Email, Salary, City, DepartmentID)
VALUES
    (101, 'Rahul', 'rahul@gmail.com', 50000, 'Hyderabad', 1),
    (102, 'Priya', 'priya@gmail.com', 45000, 'Hyderabad', 2);

-- 3. VIEW DATA
SELECT * FROM Departments;
SELECT * FROM Employees;