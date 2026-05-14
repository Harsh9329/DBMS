-- Step 1: Create Database
CREATE DATABASE CollegeDB;
USE CollegeDB;

-- Step 2: Create Departments Table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL UNIQUE
);

-- Step 3: Create Students Table with Constraints
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,              -- PRIMARY KEY
    Name VARCHAR(50) NOT NULL,              -- NOT NULL
    Email VARCHAR(100) UNIQUE,              -- UNIQUE
    Age INT CHECK (Age >= 18),              -- CHECK constraint
    DeptID INT,                             -- Foreign Key reference
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- Step 4: Insert Data into Departments
INSERT INTO Departments VALUES (1, 'Computer Engineering');
INSERT INTO Departments VALUES (2, 'Electronics');

-- Step 5: Insert Data into Students
INSERT INTO Students VALUES (101, 'Harshal', 'harshal@example.com', 20, 1);
INSERT INTO Students VALUES (102, 'Shubbu', 'shubbu@example.com', 22, 2);

-- Step 6: ALTER Table Examples
ALTER TABLE Students ADD Phone VARCHAR(15);       -- Add column
ALTER TABLE Students MODIFY Name VARCHAR(100);    -- Modify datatype
ALTER TABLE Students DROP COLUMN Phone;           -- Drop column

-- Step 7: DROP Table Example
DROP TABLE Students;

-- Step 8: RENAME Table Example
RENAME TABLE Departments TO Dept;

-- Step 9: TRUNCATE Table Example
TRUNCATE TABLE Dept;
