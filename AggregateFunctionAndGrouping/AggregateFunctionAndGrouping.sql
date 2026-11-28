/*=========================================
    AGGREGATE FUNCTIONS
    GROUP BY
    HAVING
    WHERE vs HAVING
    SQL SERVER (SSMS)
=========================================*/

-- Create Table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SalesPerson VARCHAR(50),
    ProductCategory VARCHAR(50),
    SaleAmount DECIMAL(10,2)
);

-- Insert Records
INSERT INTO Sales
VALUES
(1, 'Rahul',  'Electronics', 50000),
(2, 'Priya',  'Electronics', 30000),
(3, 'Kiran',  'Furniture',   15000),
(4, 'Anjali', 'Furniture',   25000),
(5, 'Ravi',   'Electronics', 40000),
(6, 'Sneha',  'Books',        5000),
(7, 'Arjun',  'Books',        7000),
(8, 'Divya',  'Furniture',   20000);

--------------------------------------------------
-- View Table Data
--------------------------------------------------
SELECT *
FROM Sales;

--------------------------------------------------
-- AGGREGATE FUNCTIONS
--------------------------------------------------

-- COUNT
SELECT COUNT(*) AS TotalSalesRecords
FROM Sales;

-- SUM
SELECT SUM(SaleAmount) AS TotalRevenue
FROM Sales;

-- AVG
SELECT AVG(SaleAmount) AS AverageRevenue
FROM Sales;

-- MIN
SELECT MIN(SaleAmount) AS MinimumSale
FROM Sales;

-- MAX
SELECT MAX(SaleAmount) AS MaximumSale
FROM Sales;

--------------------------------------------------
-- GROUP BY
--------------------------------------------------

SELECT
    ProductCategory,
    COUNT(*) AS TotalOrders,
    SUM(SaleAmount) AS TotalRevenue,
    AVG(SaleAmount) AS AverageRevenue,
    MIN(SaleAmount) AS LowestSale,
    MAX(SaleAmount) AS HighestSale
FROM Sales
GROUP BY ProductCategory;

--------------------------------------------------
-- HAVING
--------------------------------------------------

SELECT
    ProductCategory,
    SUM(SaleAmount) AS TotalRevenue
FROM Sales
GROUP BY ProductCategory
HAVING SUM(SaleAmount) > 50000;

--------------------------------------------------
-- WHERE
-- Filters rows BEFORE grouping
--------------------------------------------------

SELECT
    ProductCategory,
    SUM(SaleAmount) AS TotalRevenue
FROM Sales
WHERE SaleAmount >= 20000
GROUP BY ProductCategory;

--------------------------------------------------
-- WHERE vs HAVING
--------------------------------------------------

-- WHERE Example
SELECT
    ProductCategory,
    COUNT(*) AS NumberOfSales,
    SUM(SaleAmount) AS TotalRevenue
FROM Sales
WHERE SaleAmount > 10000
GROUP BY ProductCategory;

-- HAVING Example
SELECT
    ProductCategory,
    COUNT(*) AS NumberOfSales,
    SUM(SaleAmount) AS TotalRevenue
FROM Sales
GROUP BY ProductCategory
HAVING SUM(SaleAmount) > 50000;

--------------------------------------------------
-- WHERE + GROUP BY + HAVING
--------------------------------------------------

SELECT
    ProductCategory,
    COUNT(*) AS TotalOrders,
    SUM(SaleAmount) AS TotalRevenue,
    AVG(SaleAmount) AS AverageRevenue,
    MIN(SaleAmount) AS LowestSale,
    MAX(SaleAmount) AS HighestSale
FROM Sales
WHERE SaleAmount >= 10000
GROUP BY ProductCategory
HAVING SUM(SaleAmount) > 30000;

--------------------------------------------------
-- MOST COMMON INTERVIEW EXAMPLE
--------------------------------------------------

SELECT
    ProductCategory,
    COUNT(*) AS TotalOrders,
    SUM(SaleAmount) AS TotalSales
FROM Sales
WHERE SaleAmount > 10000
GROUP BY ProductCategory
HAVING SUM(SaleAmount) > 50000
ORDER BY TotalSales DESC;