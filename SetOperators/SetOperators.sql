/*=================================
    UNION
    UNION ALL
    INTERSECT
    EXCEPT
=================================*/

-- Create Table 1
CREATE TABLE ClassA
(
    StudentName VARCHAR(50)
);

-- Insert Data
INSERT INTO ClassA
VALUES
('Rahul'),
('Priya'),
('Kiran');

-- Create Table 2
CREATE TABLE ClassB
(
    StudentName VARCHAR(50)
);

-- Insert Data
INSERT INTO ClassB
VALUES
('Priya'),
('Kiran'),
('Anjali');

--------------------------------------------------
-- UNION
-- Combines records and removes duplicates
--------------------------------------------------
SELECT StudentName
FROM ClassA

UNION

SELECT StudentName
FROM ClassB;

--------------------------------------------------
-- UNION ALL
-- Combines records and keeps duplicates
--------------------------------------------------
SELECT StudentName
FROM ClassA

UNION ALL

SELECT StudentName
FROM ClassB;

--------------------------------------------------
-- INTERSECT
-- Shows common records in both tables
--------------------------------------------------
SELECT StudentName
FROM ClassA

INTERSECT

SELECT StudentName
FROM ClassB;

--------------------------------------------------
-- EXCEPT
-- Shows records in ClassA
-- but not in ClassB
--------------------------------------------------
SELECT StudentName
FROM ClassA

EXCEPT

SELECT StudentName
FROM ClassB;