-- 1. CREATE TABLES
CREATE TABLE ClassA (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL
);

CREATE TABLE ClassB (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL
);

-- 2. INSERT SAMPLE DATA
INSERT INTO ClassA (StudentID, StudentName)
VALUES
    (1, 'Aarav'),
    (2, 'Diya'),
    (3, 'Rohan'),
    (4, 'Meera');

INSERT INTO ClassB (StudentID, StudentName)
VALUES
    (2, 'Diya'),
    (4, 'Meera'),
    (5, 'Kabir');

-- 3. EXCEPT (Shows records in ClassA but not in ClassB)
-- Supported in MySQL 8.0.31+
SELECT StudentName
FROM ClassA
EXCEPT
SELECT StudentName
FROM ClassB;

-- 4. COMPATIBLE ALTERNATIVE FOR ALL MYSQL VERSIONS
SELECT DISTINCT a.StudentName
FROM ClassA a
LEFT JOIN ClassB b
    ON a.StudentName = b.StudentName
WHERE b.StudentName IS NULL;